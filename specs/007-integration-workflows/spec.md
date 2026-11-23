# Feature Specification: Integration and Workflows

**Feature Branch**: `007-integration-workflows`

**Created**: 2026-11-19

**Status**: Draft

**Input**: User description: "In this spec I want you to focus on the Integration and workflows (08-integration-and-workflows) aspect of implementing Microsoft 365 Copilot and Cowork within the organization. Also cover other platforms like Agent 365 or Purview if they are key for this. Document best practices, strategies, and considerations for establishing and managing integration and workflows for Microsoft 365 Copilot and Cowork within an organization. You are also allowed to completely rewrite the `docs\08-integration-and-workflows\index.md` and redesign all diagrams in this section and even change the design or get additional icons. Consider all other later sections after this one to only contain placeholder content, with the understanding that they will be expanded and refined in subsequent specifications. You can also redesign all existing diagrams in this section to better reflect the governance operating model and its components. Align to the design from previous sections. Consider the 900 word limit to be aspirational to ensure concise and focused documentation of the governance operating model. If you go beyond this limit, ensure that the additional content adds significant value and clarity to the governance framework being described."

## Context

The North Star documentation already has a foundation page for integration and workflows in the folder `docs/08-integration-workflows`. The description calls it `08-integration-and-workflows`; the existing folder name is kept so that links and registers stay stable. The foundation page has:

- how Copilot and Cowork fit existing tools;
- a five-row integration pattern table (in-app, index, live fetch, packaged capability, action);
- readiness considerations for data, identity, licensing, apps, and network;
- two diagrams: D-08-01, a generic integration pattern view, and D-08-02, a product-specific integration landscape in the older style.

The description's mention of the "governance operating model" is read as the integration architecture of this section.

Sections 03 to 07 are complete:

- licensing and credits (03);
- governance, risk tiers, approvals, and forums (04);
- the security control baseline, identity and access, data protection, incident response, and the in-product feedback settings (05);
- extension types, the build standard, the release pipeline, connectors and actions, the threat model, publishing and the catalog, and maker enablement (06);
- adoption waves, personas and scenarios, the champion network, communication, support, and measurement (07).

Many deferred entries point to section 08:

| From | Deferred entries |
|---|---|
| 02 | tenant, environment, and multi-geo topology; network and endpoint requirements |
| 03, 07 | industry-specific persona catalogs (03); industry-specific scenario libraries, persona catalogs, wave sequencing, champion networks, module catalogs, and template variants (07) |
| 04 | approval and exception workflow automation in the service desk |
| 05 | network and proxy blocking of unapproved AI apps; network, proxy, and identity configuration runbooks; a tenant-specific Conditional Access policy set and named locations; automated containment playbooks |
| 06 | Azure hosting architecture, model selection, and runtime operations for custom-engine agents and MCP servers; worked examples per persona and industry; worked connector examples |
| 07 | ticket categories and service desk tool integration |
| 08 | per-system integration reference designs and a connector selection catalog |
| 11 | automation of Message center intake with a ticketing tool |

This feature turns section 08 into the single home for **how** the organization connects Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork to its systems, platform foundations, and business processes:

- integration pattern selection and reference designs per system category;
- platform foundations: tenant topology, network, endpoints, and identity configuration;
- end-to-end workflow design with human approval points;
- hosting and operation of custom integration components;
- integration with IT service management;
- worked examples that combine all sections.

Microsoft Agent 365 (agent and tool registry, agent identities, observability), Microsoft Purview (audit, data loss prevention, sensitivity labels, AI data security posture), Microsoft Graph and Work IQ (grounding), and Azure (hosting as the organization's choice) are covered where they shape integration. Copilot Studio remains out of scope.

## Clarifications

### Session 2026-11-19

- Q: How many end-to-end worked examples should section 08 include, and which industries? → A: Four examples tied to the section 07 personas: manufacturing field service (facilities technician), financial services compliance evidence (compliance officer, Cowork), public sector or construction bid management (bid manager, Cowork), and professional services customer briefing (sales account manager, CRM).
- Q: How much Conditional Access detail should section 08 provide, given that section 05 owns the identity and access controls? → A: A reference policy table (policy name, users or groups, target apps, conditions, grant controls, report-only first) with placeholders that implements the section 05 controls; section 05 stays the single home of the control requirements.
- Q: May section 08 name Power Automate and Azure Logic Apps as example tools for workflow automation (approvals, ticket routing, Message center intake), or should it stay fully vendor-neutral? → A: Name Power Automate and Azure Logic Apps as optional examples (the organization's choice) next to vendor-neutral ITSM patterns; Copilot Studio and its agent flows stay out of scope.
- Q: Should automated containment playbooks block an agent, connector, or user automatically when a detection fires, or only prepare the blocking actions for a human to approve? → A: Automatic blocking only for Critical-severity detections (section 05), with immediate notification and review; for lower severities the playbook prepares the blocking actions and the incident owner approves them.
- Q: How far should section 08 go on custom-engine agents, which run on a model the organization chooses? → A: Cover hosting and runtime operations for custom-engine agents and MCP servers; name model access options with status only, and re-defer model selection and evaluation criteria to section 11.
- Q: Should the organization's proxies decrypt and inspect Copilot and Cowork traffic, or bypass inspection for Microsoft 365 endpoints? → A: Bypass TLS inspection and proxy authentication for the Microsoft 365 endpoints Copilot and Cowork use (including WebSocket connections), per Microsoft's network principles; data controls stay in Purview and DLP (section 05).
- Q: What availability and recovery targets should custom integration components (MCP servers, custom-engine agents, connector back ends) meet by default? → A: By risk tier (North Star default, adjustable): Low best effort; Medium 99.5% monthly availability, recovery within 1 business day, monitored in business hours; High 99.9% monthly availability, recovery within 4 hours, monitored around the clock.
- Q: How should integration health be measured in the section 09 KPI table? → A: Extend existing KPIs: REL-L adds custom components with monitoring, runbook, and recovery test; REL-O adds integration availability against the tier service level and error rate; COS-O adds metered integration consumption per completed task. No new KPI ids.
- Q: How far should Cowork access and credit requests be automated through the service desk? → A: Self-service request in the ITSM tool; the manager approves; the flow checks Cowork module completion and adds the user to the spending policy group automatically; credit requests are routed from the admin center to the ITSM tool for the cost owner's approval (section 03); every decision is recorded.
- Q: Should the North Star recommend Microsoft 365 Multi-Geo for organizations with users in several countries? → A: Recommend Multi-Geo for every multinational organization, with Copilot and Cowork residency behavior stated with status and the cost linked to section 03.
- Q: Should section 08 include multi-agent patterns, where one agent hands work to another (for example through Work IQ agent-to-agent endpoints), as an integration pattern? → A: Include as a labeled preview pattern with status and its approval, identity, and audit implications; not used in production workflows until Microsoft documents general availability; section 11 evaluates it at GA.
- Q: Should custom MCP servers and custom-engine agents run on one shared hosting platform operated by the platform team, or may business units host their own? → A: The shared hosting platform operated by the platform team is the default (central API gateway, shared monitoring and networking; components deployed through the section 06 release pipeline). Because this is not realistic everywhere, business units may also host their own components when they follow the reference architecture, publish them through the central API gateway, meet the tier service levels, and register them; any other hosting needs a section 04 exception.
- Q: Should custom integration components (MCP servers, custom-engine agents, connector back ends) log the content of requests (prompts, tool inputs and outputs) or only metadata? → A: Metadata only by default (operation, status, latency, correlation id, pseudonymous user id). Content logging is allowed only temporarily for troubleshooting, approved by the security and compliance reviewer, with short retention (for example 30 days).
- Q: In which Azure region should custom integration components (MCP servers, custom-engine agents, connector back ends) be hosted? → A: In the same geography as the data they process: the tenant's primary data location, or for Multi-Geo the satellite geography of the users served. Cross-geography or global services need a recorded section 04 exception with a section 05 residency check.

### Session 2026-11-20

- Q: Where should extensions, custom components, and tenant-level integration changes be tested before production? → A: By default with a scoped test audience in the production tenant using nonproduction data; a dedicated test tenant only when justified (for example High-tier custom components or tenant-level changes that can't be scoped to a test audience), with the justification recorded.
- Q: Should Copilot and Cowork connect directly to MCP servers hosted by software vendors, or go through the organization's central API gateway? → A: Directly, governed by the section 06 vendor review, admin center tool approval, the Agent 365 tools registry, and Purview DLP; the central API gateway fronts organization-built and business-unit-hosted components only.
- Q: How should Copilot and Cowork integrations reach systems that run on-premises? → A: On-premises systems are never exposed directly to the internet; synced connectors use the on-premises connector agent; live access goes through an organization-hosted component (MCP server or API) behind the central API gateway, reaching the system over private connectivity (site-to-site VPN or ExpressRoute).
- Q: Should the tier service levels for custom integration components include a response-time target, in addition to availability and recovery? → A: No extra target; only the documented host limits apply (for example under 30 seconds per Cowork MCP call).
- Q: What should happen when a synced connector indexes a source system whose item permissions can't be mapped to users or groups? → A: Index with permissions mapped from the source; content whose permissions can't be mapped may be indexed for everyone only if the content owner confirms it's meant for all employees and it holds no High-sensitivity (confidential or regulated) data; otherwise use live fetch with the user's identity or leave it out of scope.
- Q: When a workflow step makes a consequential change in a system of record (for example a financial posting, an HR record change, or a customer commitment), is the user's own Cowork approval enough, or must the system's existing approval or segregation-of-duties controls still apply? → A: AI prepares, the system approves: Copilot and Cowork create drafts or requests in the system of record, existing approval and segregation-of-duties controls are never bypassed, and the user's Cowork approval is enough only for non-consequential changes.
- Q: Must High-tier custom components also recover from the loss of a whole Azure region, or is redundancy across zones in one region enough? → A: Zone redundancy is the default. High-tier and business-critical integrations must also enable a second region in the same geography. Business flows generally don't depend on these components, so zone redundancy alone is acceptable for the rest.
- Q: Should the Azure hosting costs and metered consumption costs of custom integration components be included in the section 03 monthly showback per business unit? → A: Organization's choice; the guidance names the options without a North Star default.
- Q: Should section 08 include, as an integration pattern, the reverse direction, where the organization's own applications or non-Microsoft AI tools use Microsoft 365 data through the Work IQ API or the Copilot Retrieval API (preview)? → A: Include it as a pattern. Organization-built apps and custom-engine agents may use it with the user's delegated identity; non-Microsoft AI tools only after a vendor review (never below Medium tier); section 04 tiers apply, billing links section 03, and preview APIs are labeled.
- Q: When several ways exist to connect the same business system, in what order should the reference designs prefer them? → A: Reuse before build: 1) built-in Microsoft 365 capability; 2) Microsoft-built Copilot connector; 3) vendor-hosted MCP server or vendor connector after the vendor review; 4) organization-built MCP server or connector, only when no earlier option meets the decision criteria.
- Q: Which business processes must be documented with the workflow design template before they go live? → A: Only High-tier workflows (section 04); the template is optional for all others.
- Q: Should admin-configured Copilot connectors and hosted integration components also get a governance record in the section 06 catalog, so that one inventory lists every integration? → A: Yes, one inventory: every connector, MCP server, custom-engine agent, and connector back end gets a governance record in the section 06 catalog (owner, tier, service level, hosting model, recertification date), linked to its Agent 365 registry entry where one exists.
- Q: Who decides whether an integration counts as "business-critical" for the second-region resilience rule? → A: The organization's existing business impact analysis or business continuity classification; the business owner records the classification in the integration record and the platform owner confirms it.
- Q: How should Message center posts about Copilot, Cowork, Agent 365, and related Purview features reach the section 11 feature evaluation? → A: An automated daily pull of posts for in-scope services through the documented Message center API into the ITSM tool; one record per relevant post, tagged by service and action-required date; the platform owner triages; section 11 owns evaluation criteria and targets.
- Q: Where should the one-inventory rule and the "AI prepares, the system approves" rule live, given that they touch the section 06 catalog and the section 04 autonomy policy? → A: Section 08 is the single home of both rules; the section 06 catalog page and the section 04 autonomy policy each get only a pointer link to section 08; the decision log records the catalog scope extension.
- Q: Which terms should the glossary and section 08 use for what the organization builds and hosts versus everything it connects? → A: Two terms. "Integration" is anything in the one inventory (Microsoft-built connectors, vendor-hosted MCP servers or vendor connectors, and custom integration components), each with an integration record. "Custom integration component" is an MCP server, custom-engine agent, or connector back end that the organization or a business unit builds and hosts; service level, hosting, region, logging, and resilience rules apply only to these, because the organization can't set them for vendor-hosted or Microsoft-built options, which are governed by the section 06 vendor review and contract or by Microsoft's service terms.
- Q: Should the Multi-Geo default still apply when the organization relies on the EU Data Boundary, given that Microsoft says Multi-Geo customers are not in scope for the EU Data Boundary (plan research)? → A: Multi-Geo stays the default for multinational organizations, except where the organization relies on the EU Data Boundary; then the EU Data Boundary takes precedence, and Multi-Geo is used only after the security and compliance reviewer accepts losing EU Data Boundary scope, recorded as a decision.
- Q: How should multi-agent hand-offs be treated, given that connected agents in declarative agents and the Work IQ agent-to-agent endpoint are documented without a preview label (plan research)? → A: Allowed in production where Microsoft documents them, under the normal section 04 risk-tier rules (no automatic High tier); this replaces the earlier preview-only rule. Hand-offs that are undocumented or labeled preview (for example in Cowork) are evaluated by section 11 before production use.
- Q: How should blocking personal and foreign-tenant accounts with tenant restrictions v2 be reconciled with the TLS-bypass default, given that proxy header injection needs decryption of the sign-in domains (plan research)? → A: Organization's choice; the runbook lists universal tenant restrictions v2 through Global Secure Access (no decryption) and proxy header injection (decrypting only the documented sign-in domains, Microsoft's documented exception) without a default.
- Q: Which automation paths may the Critical-severity containment playbook use in production, given that some blocking APIs are beta (plan research)? → A: Generally available paths (session revocation, removal from the Cowork spending policy group, Microsoft Sentinel or Azure Logic Apps orchestration) and the beta APIs (agent identity disable, package block), with beta APIs labeled beta.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Choose the integration pattern for a workflow (Priority: P1)

Enterprise architects and platform owners need one place to decide how a workflow reaches an organizational system. The options are:

- staying in-app;
- grounding through Microsoft Graph and Work IQ;
- indexing through a synced connector;
- fetching live through a federated connector or a remote MCP server;
- acting through an agent or plugin action;
- delegating multi-step work to Cowork;
- building a custom-engine agent;
- bringing Microsoft 365 grounding into the organization's own apps or non-Microsoft AI tools.

They need decision criteria and reference designs for common system categories.

**Why this priority**: Every other integration decision (hosting, identity, controls, operations) follows from the chosen pattern. A wrong pattern copies data that must stay in place or grants actions that need approval design.

**Independent Test**: For five sample workflows (read customer account data, update an order, search a policy library, summarize a meeting, assemble a bid pack across apps), a reader names the pattern, the identity model, the extension type, and the risk tier link for each, using only the pattern guidance.

**Acceptance Scenarios**:

1. **Given** a workflow that needs data from an external system, **When** the architect applies the decision criteria (data location, sensitivity, freshness, read or write, identity model, host support, licensing and cost, risk tier), **Then** the guidance yields one recommended pattern with its trade-offs.
2. **Given** a common system category (customer relationship management, enterprise resource planning, IT service management, document and records management, human resources, communications, data and analytics platforms), **When** the architect looks it up, **Then** a vendor-neutral reference design names the pattern, identity model, controls, and owner.
3. **Given** a pattern that requires building an extension, **When** the architect follows it, **Then** the guidance links the section 06 extension type and build rules instead of restating them.

---

### User Story 2 - Prepare the platform foundations (Priority: P1)

Platform owners and security and compliance reviewers need the platform foundations ready before integrations and waves scale:

- tenant and environment topology, including development and test environments for extensions;
- multi-geo and data residency;
- network and endpoint requirements;
- proxy and TLS inspection guidance;
- identity configuration: tenant restrictions, a reference Conditional Access policy set, named locations, and agent identities;
- blocking unapproved AI apps at the network level.

All of this comes as checklists and runbooks.

**Why this priority**: Integrations and waves fail or leak data when endpoints are blocked, identities are misconfigured, or data residency is unclear; these are prerequisites for every pattern.

**Independent Test**: For a new office location in another region, a reader completes the readiness checklists for tenant and residency, network, and identity (one per foundation page, listed in order on the section overview), naming each item's owner and the single home of its control.

**Acceptance Scenarios**:

1. **Given** a tenant preparing for Copilot and Cowork, **When** the platform owner runs the network runbook, **Then** the guidance lists the required endpoints and connectivity, the proxy and inspection exceptions, and how to verify them.
2. **Given** an identity configuration task, **When** the reviewer applies the reference policy set, **Then** the guidance gives non-tenant-specific policies with placeholders that implement the section 05 identity and access controls without redefining them.
3. **Given** users in several geographies, **When** data residency is assessed, **Then** the guidance states where Copilot and Cowork data are stored, with status, and links the residency commitments in section 05.

---

### User Story 3 - Design end-to-end workflows with human approval points (Priority: P2)

Business owners, makers, and architects need a method to design how Copilot, Cowork, and agents take part in a business process:

- which steps AI assists and which it performs;
- where humans approve;
- how data hands off between steps;
- how failures and fallbacks work;
- what is audited;
- who owns the workflow.

**Why this priority**: Value comes from redesigned workflows, not isolated prompts, and actions in systems of record need explicit approval and failure design.

**Independent Test**: For one business process (for example a supplier onboarding or a customer complaint), a reader produces a workflow design with steps, AI role per step, approval points, failure handling, audit evidence, and owner using the template.

**Acceptance Scenarios**:

1. **Given** a business process, **When** it is mapped with the template, **Then** each step names its AI role (assist, act with approval, or none), its pattern from User Story 1, and its approval point.
2. **Given** a step that changes data in another system, **When** it is designed, **Then** the guidance requires a human approval point consistent with Cowork's action approvals and the section 04 risk tiers; a consequential change is created as a draft or request that passes the system's own approval and segregation-of-duties controls.
3. **Given** an external system that is unavailable mid-workflow, **When** the step fails, **Then** the design states the fallback and how the user is told.

---

### User Story 4 - Host and operate custom integration components (Priority: P2)

Pro developers and platform owners need a reference architecture for hosting and running custom integration components (MCP servers, custom-engine agents, connector back ends, and automation workflows). The organization chooses where they run. It covers:

- hosting options;
- the API gateway;
- authentication, including on-behalf-of user access and managed identities;
- secrets;
- private networking;
- monitoring;
- resilience;
- environments;
- cost.

Build and release rules stay in section 06.

**Why this priority**: Custom integration components carry the highest integration risk and operating cost; the deferred hosting topic from section 06 needs a home.

**Independent Test**: For an MCP server that exposes an internal API, a reader produces a hosting design (hosting option, gateway, authentication, secrets, networking, monitoring) and states which choices are Microsoft requirements and which are the organization's choice.

**Acceptance Scenarios**:

1. **Given** a new MCP server, **When** the developer chooses hosting, **Then** the guidance compares hosting options with their trade-offs, labeled as the organization's choice.
2. **Given** a component that must act as the signed-in user, **When** authentication is designed, **Then** the guidance states the documented authentication patterns and where secrets live.
3. **Given** a component in production, **When** it is operated, **Then** the guidance names the health signals, alert owners, and the section 06 recertification triggers.

---

### User Story 5 - Integrate Copilot operations with IT service management (Priority: P2)

Operations and support, the program lead, and the platform owner need Copilot and Cowork operations to run through the organization's IT service management (ITSM) tooling:

- ticket categories and routing;
- approval and exception workflows;
- Message center intake for feature evaluation;
- license and Cowork access requests;
- automated containment playbooks for incidents.

**Why this priority**: Manual hand-offs between governance, support, and incident processes create delays and gaps; several sections deferred this automation to section 08.

**Independent Test**: For three operational events (a Message center feature announcement, a request for Cowork access, a suspected agent misuse), a reader names the ITSM flow, owner, and destination for each.

**Acceptance Scenarios**:

1. **Given** a Message center post about a Copilot feature, **When** intake runs, **Then** the guidance shows how it becomes an evaluation record for section 11 without manual copying.
2. **Given** an approval or exception request, **When** it enters the service desk, **Then** it follows the section 04 decision rights and records the decision.
3. **Given** a suspected agent misuse, **When** containment starts, **Then** a playbook pattern names the blocking actions available in the Microsoft 365 admin center, Agent 365, Entra, and Purview, and links section 05 incident response for severity and targets. The actions run automatically only for Critical severity; otherwise the incident owner approves them.

---

### User Story 6 - Apply worked examples across industries (Priority: P3)

Program leads, business owners, and architects need end-to-end worked examples. Each combines a persona and entitlement (03, 07), an integration pattern (08), an extension type (06), controls (05), an adoption wave (07), and KPIs (09) for a realistic cross-industry workflow.

**Why this priority**: Examples prove the North Star holds together, but they depend on all other stories.

**Independent Test**: Given an industry and a persona, a reader finds the closest worked example and lists its pattern, controls, and KPIs.

**Acceptance Scenarios**:

1. **Given** a worked example, **When** a reader follows it, **Then** every decision links its single home in sections 03 to 07 and 09 instead of restating it.
2. **Given** an industry without its own example, **When** the reader looks for guidance, **Then** the guidance explains how to adapt the closest example.

### Edge Cases

- Data must not be copied into Microsoft Graph: the guidance steers to live fetch or keeps the system out of scope.
- A non-Microsoft AI tool asks for Microsoft 365 data through the Work IQ API or the Retrieval API: it follows the reverse-direction pattern (FR-007), with a vendor review, never below Medium tier, and the user's delegated identity.
- A source system's item permissions can't be mapped to users or groups: the content is indexed for everyone only with the content owner's confirmation and no High-sensitivity data; otherwise live fetch or out of scope (FR-008).
- A source system has no connector or MCP endpoint: the guidance states the options (build an MCP server, use an existing API through a plugin, or leave out of scope) with their section 06 tier.
- An action needs app-only permissions instead of the user's identity: the guidance flags it as a higher-risk design that needs the section 04 tier review.
- A system is on-premises: it is never exposed directly to the internet; synced connectors use the Microsoft Graph connector agent, and live access goes through a custom integration component behind the central API gateway over private connectivity (site-to-site VPN or ExpressRoute) (FR-016).
- An external system throttles or fails mid-workflow: the workflow design states retries, fallbacks, and user messages.
- Users and data sit in different geographies: the guidance states the residency behavior with status and links section 05.
- An organization that relies on the EU Data Boundary expands to several countries: Multi-Geo is used only after the security and compliance reviewer accepts losing EU Data Boundary scope, recorded as a decision (FR-010).
- A custom integration component serves users in several geographies or depends on a global service: it is deployed per geography, or a section 04 exception with a section 05 residency check is recorded.
- A proxy breaks connections that Copilot or Cowork needs (for example persistent connections or TLS inspection): the runbook lists the required exceptions.
- Cowork browser tasks reach unmanaged websites: the guidance links the section 05 device and browsing policies.
- A regulated business unit needs stricter integration rules: the guidance links the section 05 regulated pattern and section 04 tiers.
- Integration consumption costs grow unexpectedly (for example metered APIs or Copilot Credits): the guidance links the section 03 budgets and alerts.
- Government and sovereign clouds: availability differences are labeled as caveats.
- A change can't be scoped to a test audience in production (for example a tenant-wide setting): a dedicated test tenant is justified and the justification is recorded; Conditional Access changes still start in report-only mode (FR-012).
- Troubleshooting a custom integration component needs request content: content logging is switched on temporarily with security and compliance reviewer approval, short retention, and automatic switch-off; metadata logging stays the default.
- An agent calls another agent or tool chain: the guidance treats it as the multi-agent pattern (FR-007), states documented support with status and the audit and approval implications, applies the normal section 04 tier, and sends undocumented or preview hand-offs to section 11 before production use.

## Requirements *(mandatory)*

### Functional Requirements

**Scope, structure, and conventions**

- **FR-001**: The guidance MUST deepen the existing section folder `docs/08-integration-workflows` by adding pages inside it and linking them from the section page. Changes to other sections are limited to:
  - the minimal additions required by FR-020 (measurement KPIs), FR-021 (roadmap stage evidence), FR-022 (appendix registers), and FR-023 (resolved or re-pointed deferred entries);
  - a short Microsoft 365 Multi-Geo add-on subsection on the section 03 purchasing page (`docs/03-licensing-and-cost/purchasing-and-bundles.md`), so the Multi-Geo cost link in FR-010 has a target;
  - links from existing pages, including pointer links from the section 06 catalog page to the section 08 integration inventory rule (FR-015) and from the section 04 autonomy policy to the "AI prepares, the system approves" rule (FR-014);
  - minimal factual corrections recorded in the decision log, without restructuring.

  Sections 09 to 11 remain placeholders.
- **FR-002**: The section overview page `docs/08-integration-workflows/index.md` MAY be completely rewritten. The rewritten page MUST remain a stand-alone overview that follows the section-page contract. It MUST route readers to every new page through a reading path that states the question each page answers, and it MUST keep or re-point the existing deferred entries.
- **FR-003**: All diagrams in section 08 (currently D-08-01 generic and D-08-02 product-specific `integration-landscape.drawio.svg`) MAY be redesigned or replaced. Product-specific diagrams MUST use the reference-architecture style of sections 03 to 07: white canvas, titled boundary boxes, official icons with product names, and numbered steps explained in a Steps list. Replaced or renumbered diagram ids MUST be updated everywhere they are referenced.
- **FR-004**: Every page in section 08 MUST carry both a generic and a product-specific diagram. Every page MUST also follow the foundation conventions:
  - summary;
  - purpose and audience;
  - key considerations;
  - concise recommendations;
  - security, governance, and measurement implications;
  - known limitations with status and verification date;
  - deferred detail;
  - related sections;
  - Microsoft Learn references.
- **FR-005**: Additional official Microsoft icon sets MAY be obtained (for example Azure service icons for hosting components). Every set MUST come from an official Microsoft source, be recorded in the source register, be used unmodified, and never be committed. Where no official icon exists, the existing fallback rule applies. Copilot Studio icons MUST NOT be used.
- **FR-006**: Pages SHOULD stay within about 400 to 900 words outside diagrams and references; the limit is aspirational. A page, including an edited page in another section, MAY exceed 900 words when the additional content adds significant value; it then records a one-sentence `length-justification`.

**Integration patterns (US1)**

- **FR-007**: The guidance MUST define an integration pattern catalog. Patterns:
  - in-app;
  - grounding through Microsoft Graph and Work IQ;
  - synced connector;
  - federated connector;
  - remote MCP server through a plugin or Cowork connector;
  - agent or plugin action;
  - Cowork delegated multi-step work;
  - custom-engine agent;
  - Microsoft 365 grounding in other apps (the reverse direction): organization-built apps and custom-engine agents use Microsoft 365 data through the Work IQ API or the Copilot Retrieval API (status per capability, for example pay-as-you-go access for unlicensed users) with the user's delegated identity; non-Microsoft AI tools may use it only after a vendor review and are never below Medium tier; each consumer (organization app or non-Microsoft AI tool) has an integration record, and admin consent to the Work IQ API or Retrieval API permissions is granted only after the record exists; section 04 tiers apply, billing links section 03, and preview APIs are labeled with status;
  - multi-agent hand-off (one agent hands work to another, for example connected agents in declarative agents or the Work IQ agent-to-agent endpoint), with its approval, identity, and audit implications. Allowed in production where Microsoft documents it, under the normal section 04 risk-tier rules; hand-offs that are undocumented or labeled preview (for example in Cowork) are evaluated by section 11 before production use.

  Each pattern states when to use it, its data location, its identity model (delegated user or app), its host support with status, its licensing and cost implications (linking section 03), and its trade-offs.
- **FR-008**: The guidance MUST give a decision method that applies these criteria to one recommended pattern:
  - data location and sensitivity;
  - freshness;
  - read or write;
  - identity model;
  - host support;
  - cost;
  - risk tier.

  Preference order (North Star default, adjustable), "reuse before build": 1) built-in Microsoft 365 capability; 2) Microsoft-built Copilot connector; 3) vendor-hosted MCP server or vendor connector after the section 06 vendor review; 4) organization-built MCP server or connector, only when no earlier option meets the decision criteria.

  Synced connector rule (North Star default, adjustable): items are indexed with permissions mapped from the source; content whose permissions can't be mapped may be indexed for everyone only if the content owner confirms it's meant for all employees and it holds no High-sensitivity (confidential or regulated) data (section 04); otherwise the design uses live fetch with the user's identity or leaves the source out of scope.

  It MUST also give vendor-neutral reference designs for common system categories: customer relationship management, enterprise resource planning, IT service management, document and records management, human resources, communications, and data and analytics platforms. Each design names pattern, identity model, controls, and owner, and states whether a vendor-hosted MCP server is connected directly (FR-016) or a custom integration component is used. It links the section 06 extension type and build rules instead of restating them. This resolves the deferred per-system reference designs and connector selection catalog (08) and the worked connector examples (06) at category level.
- **FR-009**: The guidance MUST explain grounding through Microsoft Graph and Work IQ:
  - what each covers;
  - that answers are trimmed to the user's permissions, which depends on the section 05 oversharing remediation;
  - how Work IQ API and Copilot Retrieval API consumption is billed (linking section 03) and how they serve the reverse-direction pattern (FR-007);
  - status of preview capabilities.

**Platform foundations (US2)**

- **FR-010**: The guidance MUST define tenant and environment topology. It covers the production tenant and development or test environments for extensions. North Star default, adjustable: extensions, custom integration components, and integration changes are tested with a scoped test audience in the production tenant using nonproduction data (test instances of business systems and nonproduction hosting environments); a dedicated test tenant is used only when justified, for example for High-tier custom integration components or tenant-level changes that can't be scoped to a test audience, and the justification is recorded. It also covers multi-geo and data residency behavior for Copilot, Copilot Chat, and Cowork with status. North Star default, adjustable: every multinational organization (users in several countries) uses Microsoft 365 Multi-Geo, except where the organization relies on the EU Data Boundary: Multi-Geo customers are not in scope for the EU Data Boundary, so the EU Data Boundary takes precedence and Multi-Geo is used only after the security and compliance reviewer accepts losing EU Data Boundary scope, recorded as a decision; where Copilot or Cowork data does not follow the user's preferred data location, the guidance states it with status; the Multi-Geo cost links section 03. Residency commitments link section 05; hosting regions for custom integration components follow FR-016. Government and sovereign cloud differences are caveats. This resolves the deferred "tenant, environment, and multi-geo topology" (02).
- **FR-011**: The guidance MUST provide a network runbook:
  - required endpoints and domains;
  - persistent connection requirements;
  - proxy and TLS inspection: North Star default, adjustable, is to bypass TLS inspection and proxy authentication for the Microsoft 365 endpoints Copilot and Cowork use, including WebSocket connections and Cowork's long-lived streaming connections, per Microsoft's network principles; data controls stay in Purview and DLP (section 05). Decrypting the sign-in domains for tenant restrictions header insertion is the one exception Microsoft documents (FR-012);
  - bandwidth and latency considerations;
  - verification steps, each with an owner.

  This resolves the deferred "network and endpoint requirements" (02) and the network part of the "network, proxy, and identity configuration runbooks" (05, 08).
- **FR-012**: The guidance MUST provide an identity configuration runbook:
  - tenant restrictions for personal and foreign-tenant accounts: the organization's choice between universal tenant restrictions v2 through Global Secure Access (no decryption) and proxy header injection (decrypting only the documented sign-in domains), listed without a default;
  - a reference Conditional Access policy table with placeholders, not tenant-specific, that implements the section 05 identity and access controls without redefining them. Columns: policy name, users or groups, target apps, conditions, grant controls, and rollout (report-only first). Section 05 stays the single home of the control requirements;
  - named locations guidance;
  - identities for agents and custom integration components with status.

  This resolves the identity part of the deferred runbooks (05, 08) and the "tenant-specific Conditional Access policy set and named locations" (05) at reference level; tenant-specific values stay out of scope.
- **FR-013**: The guidance MUST describe how unapproved AI apps are blocked or limited at the network and cloud-app level, consistent with the shadow AI controls in section 05. This resolves the deferred "network and proxy blocking of unapproved AI apps" (05).

**Workflow design (US3)**

- **FR-014**: The guidance MUST define a workflow design method and template:
  - process steps;
  - the AI role per step (assist, act with approval, or none);
  - the pattern per step;
  - human approval points consistent with Cowork's action approvals and the section 04 risk tiers. North Star rule, "AI prepares, the system approves": for consequential changes in a system of record (for example financial postings, HR record changes, customer commitments, or any change the system's own controls require approval for), Copilot and Cowork create drafts or requests, and the system's existing approval and segregation-of-duties controls are never bypassed; the user's Cowork approval is enough only for non-consequential changes. Section 08 is the single home of this rule; the section 04 autonomy policy links to it;
  - data hand-offs;
  - failure handling and fallbacks;
  - audit evidence;
  - owner.

  The template is mandatory before go-live for High-tier workflows (section 04) and optional for all others (North Star default, adjustable); the "AI prepares, the system approves" rule applies to every workflow. Documented Cowork workflow capabilities are stated with status; multi-agent hand-offs follow FR-007.
- **FR-015**: The guidance MUST define how integrated workflows are operated:
  - health and error signals;
  - throttling and retries;
  - consumption cost signals (linking section 03);
  - ownership: one inventory (North Star default, adjustable): every integration (Microsoft-built connector, vendor-hosted MCP server or vendor connector, custom integration component, or reverse-direction consumer) gets an integration record, a governance record in the section 06 catalog (owner, risk tier, service level, hosting model, recertification date), linked to its Agent 365 registry entry where one exists. Section 08 is the single home of this rule; the section 06 catalog page links to it, and the decision log records the catalog scope extension;
  - change and recertification triggers (linking section 06 testing and operations);
  - service levels for custom integration components by risk tier (North Star default, adjustable): Low best effort; Medium 99.5% monthly availability, recovery within 1 business day, monitored in business hours; High 99.9% monthly availability, recovery within 4 hours, monitored around the clock. Resilience (North Star default, adjustable): zone redundancy in one region is the default for every tier; High-tier components and components a business-critical process depends on also enable a second region in the same geography, covered by the recovery test. Business-critical follows the organization's existing business impact analysis or business continuity classification; the business owner records it in the integration record and the platform owner confirms it. Automation workflows follow the service level recorded in their integration record per the automation identities default (FR-017). No North Star response-time target is set; components must stay within the documented host limits (for example under 30 seconds per Cowork MCP call), stated with status.

**Hosting custom integration components (US4)**

- **FR-016**: The guidance MUST provide a reference architecture for hosting custom integration components (MCP servers, custom-engine agents, connector back ends, and automation workflows such as ITSM automations), labeled as the organization's choice where Microsoft sets no requirement. It covers:
  - hosting options and trade-offs;
  - an API gateway;
  - authentication (delegated user access, managed identities);
  - secrets management;
  - private networking, including on-premises access (North Star default, adjustable): on-premises systems are never exposed directly to the internet; synced connectors use the Microsoft Graph connector agent; live access goes through a custom integration component behind the central API gateway over private connectivity (site-to-site VPN or ExpressRoute);
  - hosting region (North Star default, adjustable): the same geography as the data the component processes, meaning the tenant's primary data location or, for Multi-Geo, the satellite geography of the users served; cross-geography or global services need a recorded section 04 exception with a section 05 residency check;
  - monitoring and logging: metadata only by default (operation, status, latency, correlation id, pseudonymous user id); content logging (prompts, tool inputs and outputs) only temporarily for troubleshooting, approved by the security and compliance reviewer, with short retention (North Star default 30 days, adjustable);
  - resilience and scaling, following the FR-015 resilience default (zone redundancy; a second region in the same geography for High-tier and business-critical components);
  - environments;
  - cost (linking section 03): attributing hosting and metered integration costs is the organization's choice; the guidance names the options (showback per business unit using component tags, central funding of the shared platform, chargeback under the section 03 option) without a North Star default.

  Hosting model (North Star default, adjustable):
  - the default is a shared hosting platform operated by the platform team: central API gateway, shared monitoring and networking, with components deployed through the section 06 release pipeline;
  - business units may host their own components when they follow the reference architecture, publish them through the central API gateway, meet the tier service levels (FR-015), and have a governance record in the section 06 catalog (FR-015);
  - custom-engine agents' messaging endpoints are also fronted by the central API gateway where the channel lets the organization set the endpoint (Azure Bot Service with the Microsoft 365 Agents SDK calls the gateway, which forwards to the agent); Foundry-published agents use Foundry's managed channel; in both cases their calls to organizational systems and tools go through the gateway;
  - any other hosting needs a section 04 exception;
  - vendor-hosted MCP servers are connected directly, not through the central API gateway, and are governed by the section 06 vendor review, admin center tool approval, the Agent 365 tools registry, and Purview DLP.

  Build and release rules link section 06; model access options are named with status only. This resolves the hosting and runtime operations parts of the deferred Azure hosting entries (06) at reference level. Model selection and evaluation criteria are re-deferred to section 11.

**IT service management (US5)**

- **FR-017**: The guidance MUST define vendor-neutral ITSM integration patterns. Power Automate and Azure Logic Apps MAY be named as optional automation examples, labeled as the organization's choice; Copilot Studio and its agent flows stay out of scope. Patterns:
  - ticket categories and routing for Copilot, Cowork, and agent issues, consistent with the section 07 support tiers;
  - approval and exception workflow automation, following the section 04 decision rights;
  - Message center intake automation into the section 11 evaluation record. North Star default, adjustable: an automated daily pull of posts for in-scope services (Microsoft 365 Copilot, Copilot Chat, Cowork, Agent 365, and related Purview features) through the documented Message center API, stated with status, into the ITSM tool; one record per relevant post, tagged by service and action-required date; the platform owner triages; section 11 owns evaluation criteria and targets;
  - license, Cowork access, and credit request workflows, following section 03. North Star default, adjustable: a self-service request in the ITSM tool; the manager approves; the flow checks Cowork module completion (section 07) and adds the user to the spending policy group automatically; for Microsoft 365 Copilot (Premium) license requests, the cost owner approves per the section 03 entitlement rules and the flow adds the user to the group-based licensing group, with Premium onboarding (section 07) tracked, not gated; credit requests are routed from the admin center to the ITSM tool for the cost owner's approval; every decision is recorded;
  - automated containment playbook patterns that use documented blocking actions in the Microsoft 365 admin center, Microsoft Agent 365, Microsoft Entra, and Microsoft Purview, with severity and targets from section 05. Blocking runs automatically only for Critical-severity detections, with immediate notification and review; for lower severities the playbook prepares the blocking actions and the incident owner approves them. Automation may use generally available paths (session revocation, removal from the Cowork spending policy group, Microsoft Sentinel or Azure Logic Apps orchestration) and beta APIs (agent identity disable, package block), with beta APIs labeled beta.

  Automation identities (North Star default, adjustable): each ITSM automation is a custom integration component (an automation workflow) with an integration record and a managed identity, High tier because it writes with app-only permissions (section 04). The containment playbook keeps the High service level with a second region; request and intake automations record a Medium service level in their integration record, because a short delay doesn't stop business. Group changes use a role scoped to an administrative unit that holds only the spending policy and licensing groups (new groups are added to the unit when created), not tenant-wide group permissions. The containment identity is separate, used only by the playbook, and alerted on use. Message center intake stays read-only.

  This resolves the deferred entries for approval workflow automation (04), automated containment playbooks (05), ticket categories and service desk tool integration (07), and Message center intake automation (11).
- **FR-018**: The guidance MUST explain how Microsoft Agent 365 and Microsoft Purview support integration without restating their configuration from sections 04 to 06. For Agent 365:
  - the registry of agents and tools, including MCP servers;
  - tool controls;
  - agent identities;
  - activity visibility.

  For Purview:
  - audit of connector and agent activity;
  - data loss prevention and sensitivity labels across connected content;
  - AI data security posture.

**Worked examples (US6)**

- **FR-019**: The guidance MUST provide four end-to-end worked examples, tied to the section 07 personas:
  - manufacturing field service (facilities technician);
  - financial services compliance evidence (compliance officer, Cowork);
  - public sector or construction bid management (bid manager, Cowork);
  - professional services customer briefing (sales account manager, CRM).

  Each combines:
  - a persona and entitlement (03, 07);
  - an integration pattern (08);
  - an extension type and risk tier (06, 04);
  - controls (05);
  - an adoption wave (07);
  - KPIs (09).

  Each decision links its single home. The guidance MUST explain how to adapt the closest example to another industry. This resolves the deferred industry and persona example entries:
  - industry-specific persona catalogs (03);
  - worked examples per persona and industry (06);
  - industry-specific scenario libraries, persona catalogs, wave sequencing, champion networks, module catalogs, and template variants (07).

  They are resolved at worked-example level; full industry catalogs remain organization-specific.

**Cross-section integration**

- **FR-020**: Integration KPIs MUST extend existing definitions in the measurement section's KPI table, without new KPI ids:
  - REL-L adds custom integration components with monitoring, a runbook, and a recovery test;
  - REL-O adds custom integration component availability against the recorded service level and the integration error rate;
  - COS-O adds metered integration consumption per completed task.
- **FR-021**: The roadmap section's stage table MUST stay the single home of gate criteria. Each stage's exit criteria MUST gain a short "Integration evidence:" clause of about 3 to 12 words. The integration guidance MUST explain how to produce each item and link to the roadmap rather than restating gate criteria.
- **FR-022**: The guidance MUST update the appendix registers (glossary, including the terms "integration" and "custom integration component"; source register, diagram index, decision log, traceability, revalidation checklist) and record divergences from earlier statements in the decision log.
- **FR-023**: The guidance MUST resolve the deferred entries pointing to section 08 that fall within its scope (FR-008, FR-010 to FR-013, FR-016, FR-017, FR-019), and re-point the model selection part of the section 06 hosting entries to section 11. It MUST update the pointing entries in sections 02 to 08 and 11 and the follow-up topics in the contributing guide. No deferred entry may be orphaned.

**Verification and confidentiality**

- **FR-024**: Product and licensing claims:
  - All product and licensing claims MUST be verified against official Microsoft sources and cited in the source register.
  - Claims MUST be labeled with status and verification date where preview, limited, or changing.
  - Azure and other hosting services MUST be labeled as the organization's choice wherever Microsoft sets no requirement.

  Scope and confidentiality:
  - Copilot Studio MUST NOT be used as a design basis.
  - Third-party systems MUST be described by category, vendor-neutral.
  - No customer-specific information, tenant identifiers, personal data, or secrets may be included.

### Key Entities *(include if feature involves data)*

- **Integration pattern**: name, when to use, data location, identity model, host support and status, licensing and cost, trade-offs, extension type (06).
- **Reference design**: system category, recommended pattern, connection option (built-in, Microsoft-built connector, vendor-hosted, or organization-built), identity model, controls (05), risk tier (04), owner.
- **Readiness item**: area (tenant, network, identity, residency), check, evidence, owner, single home of the control.
- **Workflow design**: process, steps, AI role per step, pattern, change type (consequential or not), approval point (user approval or system of record approval), data hand-off, failure handling, audit evidence, owner.
- **Hosting design**: component type, risk tier and service level, hosting model (shared platform or business-unit hosted), hosting option, hosting region (geography of the data processed), resilience (zone redundancy or a second region), gateway, authentication, secrets, networking, monitoring, logging level (metadata, or time-limited approved content logging), environments, cost, Microsoft requirement or organization's choice.
- **Integration**: anything in the one inventory: a Microsoft-built connector, a vendor-hosted MCP server or vendor connector, a custom integration component, or a reverse-direction consumer (an organization app or non-Microsoft AI tool using the Work IQ API or Copilot Retrieval API).
- **Custom integration component**: an MCP server, custom-engine agent, connector back end, or automation workflow (for example an ITSM automation) that the organization or a business unit builds and hosts; service level, hosting, region, logging, and resilience rules apply only to these.
- **Integration record**: governance record in the section 06 catalog for an integration: type, owner, risk tier, business-critical classification, service level, hosting model, recertification date, Agent 365 registry link where one exists, vendor review (date and outcome, for vendor-hosted MCP servers, vendor connectors, and non-Microsoft reverse-direction consumers), consented API permissions (reverse-direction consumers and app-only automation identities), and billing link (Copilot Credits, pay-as-you-go, or metered APIs; section 03).
- **ITSM flow**: trigger, category, routing, owner, destination section, automation level.
- **Worked example**: industry, persona and entitlement, workflow, pattern, extension type and tier, controls, adoption wave, KPIs.
- **Integration evidence**: evidence item, producing activity, stage gate (section 10).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: For five sample workflows, a reader names the pattern, identity model, extension type, and risk tier link for all five in under 20 minutes, using only the pattern guidance.
- **SC-002**: For a new office in another region, a reader completes the tenant and residency, network, and identity readiness checklists, with an owner and single home per item, in under 30 minutes.
- **SC-003**: For one business process, a reader produces a workflow design (steps, AI role, approval points, failure handling, audit evidence, owner) from the template in under 45 minutes.
- **SC-004**: For an MCP server exposing an internal API, a reader produces a hosting design in under 30 minutes, correctly separating Microsoft requirements from the organization's choices.
- **SC-005**: For three operational events, a reader names the ITSM flow, owner, and destination section for all three.
- **SC-006**: Given an industry and a persona, a reader finds the closest worked example and lists its pattern, controls, and KPIs in under 10 minutes.
- **SC-007**: 100% of product and licensing claims in section 08 cite an official source with a verification date; 0 unlabeled preview or changing claims remain.
- **SC-008**: 100% of pages in section 08:
  - meet the foundation conventions;
  - carry both diagram tiers in the reference style;
  - pass the documentation validator with 0 failures;
  - either stay within 900 words or record a justification.
- **SC-009**: A first-time reader finds the right integration page for five sample questions from the section overview in under 5 minutes. The questions:
  - "Which pattern connects our CRM?"
  - "Which endpoints must the proxy allow?"
  - "Where do humans approve in a Cowork workflow?"
  - "How do we host an MCP server?"
  - "How does a Message center post reach evaluation?"
- **SC-010**: The deferred entries in scope are resolved, out-of-scope entries are re-pointed where needed, and no deferred entry pointing to section 08 is orphaned.
- **SC-011**: Every maturity stage in the roadmap stage table has an "Integration evidence:" clause, and the integration guidance explains how to produce each item without restating gate criteria.

## Assumptions

- Commercial cloud is assumed; government and sovereign cloud differences are labeled as caveats.
- The existing folder name `08-integration-workflows` is kept; the user's `08-integration-and-workflows` refers to the same section.
- Single homes in other sections stay as they are; section 08 links to them and adds the integration practice:
  - section 03: licensing, credits, and budgets;
  - section 04: risk tiers, approvals, and forums;
  - section 05: security controls, identity and access controls, data protection, residency commitments, and incident response;
  - section 06: extension types, build, release, publishing, and testing;
  - section 07: support tiers and adoption waves;
  - section 09: KPI definitions;
  - section 10: stage gates;
  - section 11: feature evaluation.

  Section 08 is the single home of two new rules that touch other sections, which link to it: the integration inventory rule (section 06 catalog) and the "AI prepares, the system approves" rule (section 04 autonomy policy).
- Azure services (for example for hosting, gateways, secrets, and monitoring) are described as the organization's choice wherever Microsoft sets no requirement; other clouds are not designed.
- Workflow and ITSM automation patterns are vendor-neutral; Power Automate and Azure Logic Apps are named only as optional examples (the organization's choice). Copilot Studio and its agent flows remain out of scope.
- Third-party business systems (for example CRM, ERP, ITSM) are described by category without naming vendors as requirements.
- Worked examples are cross-industry illustrations, not complete industry catalogs.
- The existing validator, reference diagram helper, icon sets, and appendix registers from features 001 to 006 are reused.
- The researcher's draft in `docs/reference/` may be used as input only; official sources win where they differ.
