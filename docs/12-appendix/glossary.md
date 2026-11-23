# Glossary

Canonical names for products, concepts, roles, and architecture components. Use these names everywhere. Product names follow Microsoft's official naming as of the verification date; see the [source register](./source-register.md). Entries sourced only from the researcher's draft (`S-001`) are not yet verified and are re-verified as the sections are written.

Copilot Studio is out of scope for this North Star; it is not defined here.

## Products and concepts

| Term | Definition | Source | Preferred name | Deprecated or avoided synonyms |
|---|---|---|---|---|
| Microsoft 365 Copilot | The AI assistant integrated into Microsoft 365 apps and chat, grounded in the web and, with the Microsoft 365 Copilot (Premium) license, in organizational data through Microsoft Graph and Work IQ; access is scoped by the signed-in user's permissions. Learn also names the app "Microsoft Copilot" (formerly Microsoft 365 Copilot) and names the licenses "Microsoft 365 Copilot (Basic)" and "(Premium)"; this North Star keeps "Microsoft 365 Copilot" as the canonical product name. | [S-020] | Microsoft 365 Copilot | Copilot add-on (still used in Learn alongside Basic and Premium; validate in Product Terms) |
| Copilot Chat | Copilot Chat (Basic) is the baseline chat experience included with eligible Microsoft 365 licenses. It primarily uses web data and uses organizational content only when the user provides it or has it open. Learn also names it "Microsoft Copilot Chat". | [S-020] | Copilot Chat | – |
| Copilot Cowork | An agentic system within Microsoft 365 Copilot that performs multi-step work across apps on the user's behalf. Cowork is an agentic system, distinct from an agent. | [S-006] | Copilot Cowork (short form: Cowork) | – |
| Skill | A directory with a required SKILL.md plus optional resources and scripts that teaches an agent or supported Microsoft experience to perform a specific job. Host support, packaging, and reuse limits differ and are not interchangeable. | [S-121] | skill | – |
| Plugin | An installable package that adds capabilities for a task. In Copilot Cowork it contains skills, connectors, or both; for other Microsoft 365 Copilot experiences it can also include supported declarative agents and MCP integration. A single packaged skill is also a plugin, and agents are a type of plugin. Users find plugins on the Plugins page (formerly Agent Store). The package does not contain the services it uses (for example, a remote MCP server runs separately). | [S-007], [S-042], [S-125], [S-254] | plugin | – |
| Connector | Cowork connectors are remote MCP servers declared in a plugin. In Microsoft 365 Copilot, Copilot connectors are a separate, synced or federated way to bring external content into scope (see the Copilot connector entry). | [S-123], [S-124], [S-125] | connector (Cowork connector, Copilot connector) | – |
| No-code agent | Learn does not define "no-code agent" as a separate agent type. Agent Builder is the maker tool that builds declarative agents; the North Star uses "no-code agent" for a declarative agent a maker builds in Agent Builder without writing code. | [S-131] | no-code agent | – |
| Declarative agent | An agent that runs on Microsoft 365 Copilot's orchestrator and models, with instructions, knowledge, and actions declared by its builder. Built with Agent Builder (no-code) or pro-code tools: Work IQ Dev Tools (recommended) or Microsoft 365 Agents Toolkit; not limited to developers. | [S-025], [S-130], [S-129] | declarative agent | developer-built declarative agent |
| Custom-engine agent | An agent built by developers with their own orchestration and models, for example with the Microsoft 365 Agents SDK, hosted by the organization and surfaced in Microsoft 365. | [S-263] | custom-engine agent | – |
| Microsoft Agent 365 | A Microsoft 365 service that provides a centralized control plane for discovering, managing, governing, and securing AI agents, including third-party agents, with an agent registry and a tools registry. Learn also calls it the observability platform for AI. Generally available for the Commercial segment, licensed per user (verified 2026-11-13); baseline registry inventory and governance actions are included with Microsoft 365 plans, and advanced features need Agent 365 or Microsoft 365 E7. A required control-plane component in this North Star. | [S-024], [S-081] | Microsoft Agent 365 | – |
| Microsoft Entra | Microsoft's identity and access product family. | [S-003] | Microsoft Entra | Azure AD |
| Microsoft Purview | Microsoft's data security, governance, and compliance product family. | [S-004] | Microsoft Purview | – |
| Microsoft Graph | The API layer through which Copilot accesses organizational content such as email, chat, and documents the user has permission to access. | [S-022] | Microsoft Graph | – |
| Work IQ | A workplace intelligence layer that lets agents access and reason over organizational data, context, and tools with permission-aware governance. Work IQ can be turned on or off for Copilot grounding; the Work IQ API is a separate usage-based offering. | [S-043] | Work IQ | – |
| Usage-based billing | A billing model that charges for AI experiences by actual consumption, measured in Copilot Credits; it complements per-user subscription licensing. Cowork access requires it. | [S-062] | usage-based billing | pay-as-you-go (a separate, related billing method; do not use as a synonym) |
| Copilot Credits | The unit in which usage-based consumption is measured for eligible Microsoft services such as Cowork; consumption is reviewed in Cost Management in the Microsoft 365 admin center. | [S-062], [S-065] | Copilot Credits | – |
| Spending policy | A policy in Cost Management in the Microsoft 365 admin center that scopes users or groups, selects agents and services such as Cowork, sets limits and alerts, and selects a billing method. For Cowork it is also the access grant, so it is an access control and not only a budget. | [S-006], [S-063], [S-045] | spending policy | budget (do not use as a synonym) |
| Copilot Credit Pre-purchase Plan (P3) | A prepaid purchase of Copilot Credits used as a billing method for usage-based billing; prepaid credits are consumed before pay-as-you-go. | [S-063], [S-064] | Copilot Credit Pre-purchase Plan (P3) | – |
| Prepaid capacity pack | Existing prepaid Copilot Credit capacity that can fund usage-based billing alongside or instead of a pre-purchase plan. | [S-064] | prepaid capacity pack | – |
| Pay-as-you-go billing policy | A billing policy in the Microsoft 365 admin center (Billing > Pay-as-you-go) that bills Copilot Chat agents, SharePoint agents, and the Retrieval API to a linked Azure subscription. It is a separate billing method from Copilot Credit spending policies. | [S-066] | pay-as-you-go billing policy | spending policy (do not use as a synonym) |
| License reclamation | North Star term for removing an unused Microsoft 365 Copilot license from a user, preferably by group membership, so it returns to the license pool for reassignment. | [S-067], [S-068] | license reclamation | – |
| Showback | North Star default cost allocation model: consumption and cost are reported to business units, capabilities, and processes without internal billing. | [S-001] | showback | – |
| Chargeback | Optional cost allocation model in which consumption is billed internally to business units; depends on the organization's finance model. | [S-001] | chargeback | – |
| Unit cost | North Star measure of licenses or Copilot Credits per unit of value, such as per active licensed user, per successful task, or per business outcome. | [S-001] | unit cost | – |
| Microsoft 365 Copilot (Basic) and (Premium) | Current Learn license names: Basic has standard access and no add-on license; Premium has the Microsoft 365 Copilot add-on license with priority access and work-data grounding. Learn also still uses "add-on" wording, so validate commercial terms against Product Terms. | [S-020], [S-061] | Microsoft 365 Copilot (Premium) for the full license; Microsoft 365 Copilot (Basic) for the standard tier | – |
| Agent registry | The inventory in the Microsoft 365 admin center (Agents > All Agents > Registry) that lists Microsoft, partner, organization-published, and creator-shared agents, with owners and unmanaged or ownerless counts. | [S-082] | agent registry | Agent Registry (capitalize only as a UI label) |
| Conditional Access | The Microsoft Entra policy engine that combines signals such as user, device, location, and risk to enforce access decisions. | [S-108] | Conditional Access | – |
| Sensitivity label | A Microsoft Purview label that classifies and can encrypt content; Copilot and Cowork honor it, and encrypted content requires VIEW and EXTRACT usage rights. | [S-100], [S-041] | sensitivity label | – |
| Data loss prevention (DLP) | Microsoft Purview policies that can block Copilot, Copilot Chat, and Cowork from processing sensitive prompts or labeled files and emails, or from using web search for sensitive prompts. | [S-101] | DLP (data loss prevention) | – |
| Security control baseline | North Star set of security controls for Microsoft 365 Copilot and Copilot Cowork, organized by layer, each with an enforcing Microsoft capability, owner, minimum risk tier, maturity stage, license, and status. Assumes Microsoft 365 E5 plus Microsoft 365 Copilot (Premium), with E3 fallbacks. A North Star design. | [S-001] | security control baseline | – |
| Compensating control | A control that reduces the risk of a documented product gap or an unlicensed capability until the gap closes. | [S-001] | compensating control | – |
| AI incident | A security or responsible AI event involving Microsoft 365 Copilot, Copilot Cowork, an agent, or an extension, with severity Critical, High, Medium, or Low. A North Star term. | [S-001] | AI incident | – |
| Prompt injection | An attack that hides instructions in a prompt (direct) or in content such as documents, email, or web pages that Copilot processes (indirect). Microsoft Learn uses "prompt injection" and "jailbreak". | [S-117] | prompt injection | XPIA (not used on Learn) |
| Jailbreak | An attempt to make the model ignore its safety rules; Copilot detects and blocks known patterns and logs detections. | [S-117] | jailbreak | – |
| Shadow AI | Use of non-Microsoft AI apps that the organization has not approved. | [S-001] | shadow AI (non-Microsoft AI apps) | – |
| Responsible AI impact assessment | North Star assessment of a use case's purpose, affected people, potential harms, mitigations, human oversight, transparency, and monitoring, scaled by risk tier. | [S-001] | responsible AI impact assessment | – |
| Microsoft Entra Agent ID | Identity and security framework that extends Microsoft Entra to AI agents; agent identities are service principals with human sponsors. | [S-116] | Microsoft Entra Agent ID | – |
| Data Security Posture Management (DSPM) | The current Microsoft Purview solution for data security posture, including data risk assessments and AI activity; "DSPM for AI (classic)" and "DSPM (classic)" are legacy versions. | [S-112] | Data Security Posture Management (DSPM) | DSPM for AI (only for the classic version) |
| Certification tier | Retired North Star classification (personal, departmental, enterprise or high-impact). Replaced by risk tiers: personal maps to Low, departmental to Medium, and enterprise or high-impact to High. | [S-001] | risk tier | certification tier (retired; use risk tier) |
| Risk tier | North Star classification (Low, Medium, High) that sets the minimum evidence, approver, decision time, and recertification cadence for an agent, plugin, skill, connector, or Cowork scenario. The highest tier triggered by any criterion wins. A North Star design, not a Microsoft classification; it replaces the certification tier. | [S-001] | risk tier (Low, Medium, High) | certification tier |
| Prohibited (risk category) | North Star category for requests that are not allowed at any tier, such as consequential automated decisions about people without human review. Any Prohibited criterion makes the whole request Prohibited. | [S-001] | Prohibited | – |
| Copilot center of excellence | North Star central governance body, staffed by the platform owner, program lead, enterprise architect, and security and compliance reviewer, that runs the platform, the policy catalog, and Medium-tier approvals. A body, not a role. | [S-001] | Copilot center of excellence | CoE (abbreviation only after first use) |
| Copilot controls | Microsoft's framework for governing Microsoft 365 Copilot and agents, organized in three pillars: Security and governance, Management controls, and Measurement and reporting. Formerly named "Copilot Control System". | [S-085] | Copilot controls | Copilot Control System (former name) |
| Copilot connector | A Microsoft 365 Copilot connector that brings external data into Copilot and Microsoft Search: synced (indexed into Microsoft Graph) or federated (fetched live through MCP). Distinct from a Cowork connector. | [S-163] | Copilot connector (synced or federated) | Graph connector (older name) |
| Federated connector | A Copilot connector that uses Model Context Protocol to fetch data in real time with the user's identity, without indexing it into Microsoft 365. | [S-164] | federated connector | – |
| Synced connector | A Copilot connector that indexes external data into Microsoft Graph and respects source permissions. | [S-163] | synced connector | – |
| Copilot adoption community | A prebuilt Viva Engage community where users ask questions, learn best practices, and get peer and IT support for Copilot. | [S-140] | Copilot adoption community in Viva Engage | – |
| Microsoft Copilot Dashboard | A dashboard in Viva Insights (Copilot Analytics) covering readiness, adoption, impact, and sentiment for Copilot. | [S-141], [S-142], [S-141] | Microsoft Copilot Dashboard (Copilot Dashboard) | – |
| Viva Pulse | A survey tool whose results can feed Copilot sentiment into the Copilot Dashboard. | [S-143] | Viva Pulse | – |
| KPI | A measure with a dimension, a type (leading or outcome), a definition, a data source, a review cadence, and a known coverage gap. | [S-001] | KPI | – |
| Leading indicator | A KPI that predicts an outcome and can be acted on before the outcome appears. | [S-001] | leading indicator | – |
| Outcome metric | A KPI that shows the result achieved. | [S-001] | outcome metric | – |
| Maturity stage | One of five North Star stages (Foundation, Controlled pilot, Production, Scale, Agentic enterprise), each with objectives, mandatory controls, KPIs, and exit criteria. A North Star design, not a Microsoft-defined model. | [S-001] | maturity stage | – |
| Stage gate | A review at which the AI council advances, holds, or reverts a maturity stage based on an evidence pack. | [S-001] | stage gate | – |
| Frontier | Microsoft's opt-in program that gives admin-selected users preview access to features before general availability; managed under Copilot > Settings in the Microsoft 365 admin center. Preview, subject to change. | [S-223] | Frontier | – |
| Standard release and Deferred release | The default release audience for generally available features, and an audience that receives them about 30 days later; they apply to the services listed in the source, not to Microsoft 365 Apps. | [S-223], [S-224] | Standard release, Deferred release | – |
| Message center | The Microsoft 365 admin center feed (Health > Message center) of upcoming changes, with a relevance recommendation and release status. | [S-222] | Message center | – |
| Evaluation record | The North Star record of a feature's assessment, pilot result, owner, and adopt, defer, or decline decision. | [S-001] | evaluation record | – |
| Plugins page | The user-facing catalog in Microsoft 365 Copilot (formerly Agent Store) with sections such as Built by Microsoft, Built by your org, and Agents for your team. | [S-254] | Plugins page | Agent Store (former name) |
| Agent action | An API plugin or MCP plugin that a declarative agent calls; not independently installable. | [S-267] | agent action | – |
| Remote MCP server | A Model Context Protocol server that runs outside the plugin package, is reached over public HTTPS, and is owned by the service owner. | [S-137] | remote MCP server | – |
| Work IQ Dev Tools | The `wiqd` CLI, the recommended pro-code tool for plugins and declarative agents. Learn pages differ on its status (generally available versus preview, verified 2026-11-19). | [S-129] | Work IQ Dev Tools (WIQD) | – |
| Governance record | North Star record per extension that holds the fields the Microsoft Agent 365 registries do not document, such as risk tier, recertification date, support contact, reuse count, catalog status, and the owner of Tools registry entries; it links to the registry entry and the source repository. | [S-001] | governance record | – |
| Maker persona | North Star grouping of extension builders (business maker, pro developer, platform team) that sets which extension types and risk tiers each may build. | [S-001] | maker persona | – |
| Vendor review | North Star questionnaire for external services and partner extensions covering data handling and residency, permissions, publisher verification, security posture, support, change notification, and exit. | [S-001] | vendor review | – |
| User-managed extension | North Star term for a personal skill, or a plugin or Agent Builder agent shared with specific people. It is outside the catalog and pipeline because no tenant control prevents it, and is controlled after sharing by blocking, DLP, audit, and registry review. | [S-126] | user-managed extension | – |
| Adoption wave | North Star unit of rollout: a pilot wave, a standard wave, or the organization-wide launch, each with a business outcome and baseline, a sponsor, readiness criteria, and a support period. | [S-001] | adoption wave | rollout ring (for adoption) |
| Organization-wide launch | North Star final adoption wave that enables all remaining Microsoft 365 Copilot (Premium) and Cowork users once the pilot wave and at least one standard wave have closed and the kit is stable. | [S-001] | organization-wide launch | big-bang launch |
| Copilot Chat light track | North Star enablement for all employees with Copilot Chat (Basic): self-paced basics, responsible use, and community. It opens at the Controlled pilot stage once Conditional Access covers all employees, otherwise at Production, independent of waves. | [S-001] | Copilot Chat light track | – |
| Manager briefing | North Star session of about 45 minutes for people managers before a wave launch: the wave outcome, modeling use, responding to job and monitoring concerns, and the group-level reporting stance. | [S-001] | manager briefing | – |
| Re-enablement offer | North Star champion offer (a 15-minute session or two role scenarios) made at the 30-day inactivity review, before license reclamation. | [S-001] | re-enablement offer | – |
| Frontier subset | North Star named group of about 10% of adoption champions plus the platform team, enrolled in Frontier as the default pilot audience for new features. | [S-223] | Frontier subset | – |
| Copilot Success Kit | Microsoft's adoption kit on the Microsoft Adoption site with implementation, user enablement, and technical readiness guides, the Scenario Library, and engagement templates. | [S-150] | Copilot Success Kit | – |
| Copilot Academy | Microsoft's learning program for Copilot in Viva Learning, enabled by default for Microsoft 365 users; knowledge administrators can restrict it. | [S-279] | Copilot Academy | – |
| Adoption Score (AI adoption) | Microsoft 365 admin center Adoption Score category for AI; a score of 100 means every licensed user is active on at least 12 of the past 28 days. | [S-161] | Adoption Score | – |
| Organizational messages | Messages scheduled in the Microsoft 365 admin center and delivered on Windows surfaces, in Teams, or by premade email; premade or, in E3 or E5 tenants, fully custom; they can target groups or licensed users who stopped using Copilot. | [S-291] | organizational messages | – |
| Integration | North Star term for anything in the integration inventory: a Microsoft-built connector, a vendor-hosted MCP server or vendor connector, a custom integration component, or a reverse-direction consumer (an organization app or non-Microsoft AI tool using the Work IQ API or Copilot Retrieval API). Each has one integration record. | [S-001] | integration | – |
| Custom integration component | North Star term for an MCP server, custom-engine agent, connector back end, or automation workflow (for example an ITSM automation) that the organization or a business unit builds and hosts. Service level, hosting, region, logging, and resilience rules apply only to these. | [S-001] | custom integration component | custom component; organization-hosted component; organization-built component |
| Integration record | North Star governance record of an integration in the section 06 catalog: owner, risk tier, business-critical classification, service level, hosting model, recertification date, Agent 365 registry link, vendor review, consented API permissions, and billing link. | [S-001] | integration record | – |
| Integration pattern | One of the North Star ways a workflow reaches a system, for example synced connector, federated connector, remote MCP server, Cowork delegated work, custom-engine agent, or Microsoft 365 grounding in other apps. | [S-163], [S-164] | integration pattern | – |
| Central API gateway | North Star single entry point that publishes custom integration components (MCP servers, connector back ends, and custom-engine agent messaging endpoints where the channel allows), validates tokens, applies policies, and logs metadata; for example Azure API Management, the organization's choice. | [S-350] | central API gateway | – |
| Shared hosting platform | North Star default hosting platform for custom integration components, operated by the platform team with the central API gateway, shared monitoring, and shared networking. | [S-001] | shared hosting platform | – |
| AI prepares, the system approves | North Star rule that consequential changes in a system of record are created as drafts or requests that pass the system's own approval and segregation-of-duties controls; the user's Cowork approval covers only non-consequential changes. | [S-001] | "AI prepares, the system approves" | – |
| Reuse before build | North Star preference order for connecting a system: built-in Microsoft 365 capability, Microsoft-built Copilot connector, vendor-hosted option after the vendor review, then a custom integration component. | [S-001] | reuse before build | – |
| Business-critical integration | An integration that a process classified as business-critical in the organization's business impact analysis depends on; North Star default: it runs in a second region of the same geography. | [S-001] | business-critical integration | – |
| Microsoft Graph connector agent | Microsoft's agent, installed on a Windows host in the source network, that synced Copilot connectors need for on-premises sources. | [S-328] | Microsoft Graph connector agent (short: connector agent) | on-premises connector agent |
| Microsoft 365 grounding in other apps | North Star reverse-direction pattern in which organization apps or non-Microsoft AI tools use Microsoft 365 data through the Work IQ API or the Copilot Retrieval API with the user's delegated identity. | [S-334], [S-340] | Microsoft 365 grounding in other apps | – |

## Canonical roles

Front matter `audience` values in section pages must come from this list.

| Role | Responsibility summary |
|---|---|
| platform owner | Owns the Copilot and Cowork platform configuration, policy baseline, and reference architecture. |
| security and compliance reviewer | Approves data, tool, and permission use; reviews security and responsible AI evidence. |
| business owner | Owns the use case value, funding request, and acceptance of risk and support. |
| maker/developer | Builds and maintains skills, plugins, and agents. |
| operations and support | Monitors, supports, and handles incidents. |
| adoption champion | Drives local adoption, shares practices, and gathers feedback. |
| AI council | Decides enterprise AI policy, risk appetite, risk tiers, High-tier approvals, and exceptions. |
| business-unit governance lead | Runs intake, first-line approval of Low-tier requests, and local reviews for a business unit. |
| program lead | Runs the Copilot and Cowork program, roadmap, and measurement. |
| enterprise architect | Owns the North Star architecture and its consistency. |
| cost owner | Accountable for the budget, spending policies, and license reclamation decisions for a scope; often the business owner or a named delegate. |
| finance partner | Sets the funding approach and reviews forecasts and cost allocation. |

## Architecture components

Component names are identical across all layers and diagrams. Each component has a row in the [traceability view](./traceability.md).

| Component | Layer | Description |
|---|---|---|
| Users and personas | Context | The people who use Copilot and Cowork. |
| Microsoft 365 Copilot experience | Experience | Copilot in Microsoft 365 apps and Copilot Chat. |
| Copilot Cowork experience | Experience | Cowork tasks run on behalf of users. |
| Extensibility plane | Extensibility | Skills, plugins, connectors, and agents. |
| Data and action plane | Data and action | Microsoft Graph, Work IQ, Microsoft 365 content, and approved external systems. |
| Control plane | Control | Identity, data protection, governance, cost, and lifecycle controls. |
| Observability | Operations | Usage, cost, audit, quality, and reliability telemetry. |
| Adoption and enablement | Operations | Training, community, champions, and communications that move users from access to sustained use. |
