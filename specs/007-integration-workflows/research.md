# Research: Integration and Workflows

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md) | **Verified**: 2026-11-20 on Microsoft Learn and one official Microsoft licensing page (commercial cloud)

Full verification notes with quotes are kept outside the repository (session research reports A to D). This file records the decisions and the facts the pages must respect. Source ids S-308 to S-384 are reserved for this feature (research R14); only ids that pages actually cite are registered.

Four findings from this research changed earlier clarifications. The user decided them on 2026-11-20, and the spec records them in its Clarifications section:
- the Multi-Geo and EU Data Boundary precedence;
- multi-agent hand-offs in production where documented;
- tenant restrictions as the organization's choice;
- containment automation including beta APIs.

## R1 – Page structure

- **Decision**: Rewrite the overview and add ten pages:
  - `integration-patterns.md` (US1)
  - `reference-designs.md` (US1)
  - `tenant-and-environments.md` (US2)
  - `network-runbook.md` (US2)
  - `identity-runbook.md` (US2)
  - `workflow-design.md` (US3)
  - `hosting-architecture.md` (US4)
  - `integration-operations.md` (FR-015 and FR-018; serves US3 and US4)
  - `itsm-integration.md` (US5)
  - `worked-examples.md` (US6)

  Keep the folder name `08-integration-workflows`. Every page has one generic and one product diagram. The worked examples page has one product diagram per example (four), because each example combines different products. That makes 25 diagrams in reading order.
- **Rationale**: Mirrors sections 03 to 07 (flat pages, one reader question per page). The network and identity runbooks are long, checklist-style references that would exceed about 1,500 words together. Operations and the Agent 365 and Purview explanation share one page because both describe running integrations after release.
- **Alternatives considered**:
  - One page per user story (six pages). The platform foundations and hosting pages would far exceed 900 words.
  - A separate Agent 365 and Purview page. It would mostly restate sections 04 to 06.
  - One combined worked-example diagram. It would be too dense to read.

## R2 – Naming and terms

- Learn uses "Microsoft Copilot" on `copilot/` pages and "Microsoft 365 Copilot" on residency and extensibility pages [S-020], [S-314].
- Copilot connectors are synced (indexed) or federated (live, through MCP) [S-163], [S-164].
- **Decision**: Keep the glossary product names (DR-025). Add these glossary terms:
  - integration;
  - custom integration component;
  - integration record;
  - integration pattern;
  - central API gateway;
  - shared hosting platform;
  - "AI prepares, the system approves" (with consequential change);
  - reuse before build;
  - business-critical integration;
  - Microsoft 365 grounding in other apps (reverse direction);
  - Microsoft Graph connector agent (analysis decision 2026-11-20).

  New terms fill the glossary's "Preferred name" and "Deprecated or avoided synonyms" columns.

  Use Microsoft's name "Microsoft Graph connector agent" on first mention per page and "connector agent" afterwards [S-328] (analysis decision 2026-11-20). Third-party systems are named by category only. Avoid naming ITSM vendors even where Learn examples do [S-065].

## R3 – Integration patterns and the decision method (US1)

**Connectors**
- **Synced Copilot connectors**: index external content into Microsoft Graph with source permissions [S-163].
  - Indexing is at no extra cost for Microsoft 365 licensed tenants. Copilot grounding needs a Microsoft 365 Copilot license or Microsoft 365 E7 [S-330].
  - Access is "only people with access to this data source" or "visible to everyone". It can't be changed after the connection is created [S-331].
  - On-premises sources need the Microsoft Graph connector agent: a Windows host, outbound 443, up to three connections per agent, and no proxy authentication [S-328].
  - Microsoft-built and partner-built connectors are separated in the gallery [S-329].
  - Throttling returns HTTP 429. Connection and item quota numbers are not documented (verified 2026-11-20) [S-332].
- **Federated connectors**: generally available [S-220]. They use MCP, the user's identity and permissions, and OAuth 2.0, with no indexing.
  - Hosts: Copilot Chat, agents, Cowork, and Copilot in Word, Excel, PowerPoint, and Outlook; Researcher is read-only.
  - Write tools need user approval, and activity can be audited in Purview [S-164].
  - They need a Copilot license or Microsoft 365 E7 and aren't supported with pay-as-you-go [S-330].
  - Calls to MCP servers and federated connectors come from static egress IP addresses, with an EU subnet [S-333].
  - The processing location is not documented (verified 2026-11-20).

**Remote MCP servers**
- Cowork connectors need Streamable HTTP, TLS 1.2 or later, and under 30 seconds per tool call; API key authentication isn't available in Cowork yet [S-125].
- Plugins need a public HTTPS endpoint, TLS 1.2 or later, and a supported transport [S-137].
- Declarative-agent MCP plugins support Entra SSO, Dynamic Client Registration, OAuth 2.0, or anonymous access, but not API keys [S-138].
- Admins approve MCP servers under Agents > Tools > Requests; the Requests tab is preview [S-084]. The Tools registry blocks servers, and per-tool control is rolling out [S-255].
- First use prompts the user; later reads are silent unless overridden [S-257].

**Work IQ API**
- Generally available since 2026-06-16, with A2A, remote MCP, and REST endpoints [S-338], [S-334].
- Delegated only; application-only authentication isn't supported [S-334], [S-337].
- Billed in Copilot Credits independently of Copilot licensing [S-043]. The MCP `retrieve` tool is public preview [S-336].
- Documented in non-Microsoft AI tools (for example ChatGPT) [S-347].

**Copilot APIs**
- The Copilot Retrieval API has a v1.0 endpoint, at no extra cost for Copilot-licensed users, with delegated permissions only [S-340], [S-342].
- Pay-as-you-go access for unlicensed users is preview and covers SharePoint and connectors only [S-341].
- Chat and Search APIs are preview [S-339].

**Custom-engine agents**
- The organization provides orchestration, models, and hosting [S-263].
- Agents SDK agents need an Azure Bot Service resource and a hosted endpoint [S-343].
- Foundry agents publish to Copilot and Teams without a separate bot resource [S-344].
- The Agent 365 SDK adds identity, tooling, and observability but doesn't host [S-345].
- Copilot Managed Runtime hosts line-of-business apps, not custom-engine agents. Its Learn pages no longer carry a preview label, unlike the register entry [S-077]; flagged for revalidation.

**Multi-agent**
- Connected (worker) agents in declarative agents are brokered by Copilot Chat, with no preview label [S-346].
- Work IQ A2A is generally available [S-335], [S-338].
- Cowork hand-off is not documented (verified 2026-11-20).

**Decision**
- Each reverse-direction consumer (organization app or non-Microsoft AI tool) gets an integration record, and admin consent to the Work IQ API permissions [S-337] is granted only after the record exists (analysis decision 2026-11-20).
- Ten-pattern catalog as in FR-007, with:
  - the "reuse before build" preference order;
  - the synced connector rule (unmappable permissions);
  - the reverse-direction pattern: Work IQ API or Retrieval API, delegated identity, vendor review for non-Microsoft AI tools, never below Medium;
  - multi-agent hand-offs allowed where Microsoft documents them, under normal tiers; undocumented or preview hand-offs go to section 11.
- Because access mode can't be changed after creation, the synced connector rule applies at design time.
- No North Star response-time target. Pages state the documented host limit for Cowork (under 30 seconds per call) and say limits for other hosts are not documented.

## R4 – Reference designs (US1)

- **Decision**: One table row per system category:
  - customer relationship management;
  - enterprise resource planning;
  - IT service management;
  - document and records management;
  - human resources;
  - communications;
  - data and analytics platforms.

  Each row names the recommended pattern, the connection option from the preference order, identity, controls, tier, and owner. Writes to systems of record follow "AI prepares, the system approves".
- The product diagram shows the three connection options side by side:
  - a Microsoft-built connector;
  - a vendor-hosted MCP server connected directly;
  - a custom integration component behind the central API gateway.

  It also shows an on-premises system reached through the connector agent and private connectivity.

## R5 – Tenant topology, environments, Multi-Geo, residency (US2)

**Residency**
- Copilot and Copilot Chat store interaction data in the user's Preferred Data Location. Without a valid one, data goes to the tenant's Primary Provisioned Geography; storage is per interacting user [S-314].
- Cowork's commitment depends on the tenant's Default Geography (country list). Workspace files and skills follow OneDrive and SharePoint residency [S-105].
- S-006 says Cowork follows the same model as Copilot. Cowork storage by Preferred Data Location is not documented (verified 2026-11-20).
- Advanced Data Residency covers Copilot interaction content [S-315].
- Synced connector content is stored in the tenant's region, and its Multi-Geo behavior is not documented [S-275].

**EU Data Boundary**
- Copilot is an EU Data Boundary service [S-232].
- Flex routing may infer outside it at peak [S-316]. Cowork in the EU Data Boundary supports only GPT models [S-317]. Claude models are outside it until they move in [S-238].

**Multi-Geo**
- An add-on per satellite user. Enterprise Agreement customers license at least 5% of eligible users, and small business and education plans aren't eligible.
- Multi-Geo customers are not in scope for the EU Data Boundary [S-318].

**Test environments**
- Developer Program sandboxes from July 2026 allow add-on purchases (E5, 25 licenses) [S-326].
- Copilot licenses are a paid purchase there; a Cowork trial in a sandbox is not documented [S-327].

**Decision**
- Scoped test audience in production with nonproduction data by default; a dedicated test tenant only when justified (clarification).
- Multi-Geo for multinational organizations, except where the organization relies on the EU Data Boundary. There the EU Data Boundary takes precedence, and Multi-Geo needs the security and compliance reviewer to accept losing that scope, recorded as a decision (user decision 2026-11-20).
- Custom integration components are hosted in the geography of the data they process.
- The Multi-Geo license facts get a short add-on subsection on the section 03 purchasing page, so the FR-010 cost link has a target (analysis decision 2026-11-20).
- Each foundation page (tenant and environments, network runbook, identity runbook) carries its own readiness checklist, and the overview lists the three in order for SC-002 (analysis decision 2026-11-20).
- The residency table states each documented behavior and each gap with its date.

## R6 – Network runbook and unapproved AI apps (US2)

**Network**
- Bypass TLS decryption, inspection, and content filtering for Microsoft 365 domains. Proxy authentication and blocking WebSockets cause issues [S-308].
- TLS break-and-inspect and proxy authentication are incompatible with Optimize and Allow endpoints [S-309]. Bypass TLS decryption for `*.cloud.microsoft` [S-310].
- Copilot needs the whole `*.cloud.microsoft` domain and full WebSocket Secure connectivity to `*.office.com`, `*.cloud.microsoft`, and `copilot.cloud.microsoft` [S-160]. Copilot app endpoints are listed in [S-311].
- Cowork network requirements [S-312]:
  - required domains: `*.gateway.prod.island.powerapps.com:443`, `copilot.cloud.microsoft`, sign-in, and Graph;
  - long-lived SSE streaming with no timeout, or at least 30 minutes;
  - TLS inspection not supported;
  - the PowerPlatformInfra service tag for IP-based firewalls.
- Cowork browser tasks run on the user's device in Edge and inherit Conditional Access, DLP, and tenant browsing policies [S-006], [S-115].
- The IP address and URL web service provides machine-readable endpoint sets [S-313].
- The principles page no longer uses the Optimize, Allow, and Default names; the web service still does. Pages cite both.

**Unapproved AI apps**
- Defender for Cloud Apps has a Generative AI category. Unsanctioned apps are blocked on devices with Defender for Endpoint and Network Protection [S-120], [S-323].
- Global Secure Access has an Artificial Intelligence web category [S-324] and Shadow AI discovery [S-325].
- Edge for Business DLP blocks sharing sensitive data with unmanaged AI apps [S-233].

**Decision**
- The runbook table lists traffic classes with treatment and verification steps:
  - Microsoft 365 required endpoints;
  - Copilot WebSocket;
  - Cowork streaming and gateway;
  - sign-in;
  - Microsoft static egress to MCP servers.
- The proxy exception is the documented sign-in-domain decryption for tenant restrictions, only if the organization chooses that option (R7).
- Blocking uses Defender for Cloud Apps and Global Secure Access, with section 05 as the home of the shadow AI control requirement.

## R7 – Identity runbook (US2)

**Tenant restrictions v2** [S-319]
- Authentication-plane protection is generally available; data-plane and Windows enforcement are preview.
- Universal tenant restrictions through Global Secure Access need no decryption. Proxy header injection decrypts only the sign-in domains (a documented exception).
- Entra ID P1 or P2.
- Microsoft advises not blocking `copilot.cloud.microsoft` for personal accounts [S-040].

**Conditional Access**
- The Office 365 app group includes Enterprise Copilot Platform and related Copilot resources [S-113].
- The Cowork host app must be allowed [S-312]; whether it is in the Office 365 group is not documented (verified 2026-11-20).
- Named locations: IP ranges, countries, or the Global Secure Access compliant network [S-320], [S-321].

**Agent identities**
- Conditional Access for agents needs Microsoft 365 E7, or Agent 365 with Entra P1 or Microsoft 365 E3. Agent risk is preview, and policies have no effect for API-key agents [S-322], [S-244].
- Agent ID is available to all Entra customers [S-116]. Identities can be disabled in the Entra admin center [S-374].
- Managed identities for Azure-hosted components [S-357].

**Decision**
- Tenant restrictions are the organization's choice between universal tenant restrictions through Global Secure Access and proxy header injection, listed without a default (user decision 2026-11-20).
- The reference Conditional Access table uses placeholders:
  - pilot and all users, Office 365 group plus the Cowork host app;
  - administrators;
  - agent identities (block except approved);
  - report-only first.

  It implements, not redefines, the section 05 controls.

## R8 – Workflow design and approvals (US3)

- Cowork asks the user before sending email, posting, or changing shared systems [S-006], [S-021], [S-119].
- Federated connector writes need user approval [S-164]. MCP and API plugin confirmation prompts are in [S-257].
- Microsoft offers a pilot charter and decision scorecard for a Cowork workflow [S-284].
- **Decision**: The template columns follow the data model. "AI prepares, the system approves" means:
  - consequential changes are drafts or requests in the system of record, with its approval and segregation-of-duties controls;
  - the user's Cowork approval covers only non-consequential changes;
  - the template is mandatory for High-tier workflows;
  - failure handling covers HTTP 429 and throttling, timeouts, and fallbacks with user messages.

## R9 – Hosting reference architecture (US4)

**Gateway (API Management)**
- Exposes a REST API as an MCP server, or governs an existing remote MCP server (MCP 2025-06-18 or later, Streamable HTTP). Not labeled preview, though no page states general availability [S-348], [S-349], [S-350].
- Validates Entra tokens inbound and uses credential manager outbound. Policies apply per MCP server [S-351].
- Logs MCP telemetry to Application Insights without tool arguments and results unless payload logging is enabled [S-369].

**Compute (the organization's choice)**
- Container Apps or App Service for custom servers; Functions for lightweight tools, with Premium to avoid cold starts [S-355].
- Functions MCP extension with Streamable HTTP [S-352]; Container Apps with HTTP ingress [S-353]; App Service bring-your-own [S-354].
- Entra ID doesn't support Dynamic Client Registration, so clients need a preconfigured client ID [S-356].

**Identity**
- Managed identities [S-357]; Key Vault with managed identity [S-358].
- On-behalf-of for delegated user access, user principals only [S-359].

**Networking**
- Private endpoints [S-360]; API Management v2 virtual network integration or classic injection [S-361].
- Site-to-site VPN [S-362] and ExpressRoute [S-363] for on-premises systems.
- Static egress [S-333]:
  - MCP calls from declarative agents and federated connectors come from a static egress list with an EU subnet;
  - the list can change with seven days' notice;
  - agent-to-agent calls are not covered;
  - Cowork uses separate published ranges [S-312];
  - IP allow-listing doesn't replace authentication.

**Resilience**
- API Management Premium (classic) supports zones and multi-region; Premium v2 and Standard v2 support zones only [S-364].
- Container Apps zone redundancy is set at creation and needs a virtual network [S-365]. Functions Flex Consumption and Premium support zones; Consumption doesn't [S-366].
- A geography is a data residency boundary [S-367]. Region pairs give no automatic failover [S-368].

**Cost**: tags group billing data [S-370].

**Decision**
- Reference architecture: a central API gateway (API Management, a zone-redundant tier) in front of Container Apps as the default compute.
  - Functions Flex Consumption or Premium for lightweight tools; App Service as an alternative.
  - Custom-engine agents through the Agents SDK with Azure Bot Service, or Foundry publishing.
  - Managed identities, Key Vault, private back ends, and VPN or ExpressRoute.
  - Application Insights with payload logging off (metadata only).
  - Optional defense in depth: allow-list the static egress list (declarative agents, federated connectors) plus the Cowork ranges, exclude agent-to-agent callers, and refresh on Microsoft's seven-day change notice; Entra token validation at the gateway stays mandatory (analysis decision 2026-11-20).
- All of this is labeled the organization's choice.
- High-tier and business-critical components use a second region in the same geography: API Management Premium (classic) multi-region, or a second gateway instance with traffic routing. The recovery test covers failover.
- Custom-engine agents (analysis decision 2026-11-20): where the channel lets the organization set the endpoint, the central API gateway also fronts the messaging endpoint (Azure Bot Service with the Agents SDK calls the gateway, which forwards to the agent) [S-343]. Foundry-published agents use Foundry's managed channel [S-344]. In both cases calls to organizational systems and tools go through the gateway.
- Model access options are named with status only; model selection is deferred to section 11.

## R10 – Integration operations, Agent 365, and Purview (FR-015, FR-018)

**Agent 365**
- Generally available for the commercial segment and included in Microsoft 365 E7 [S-024], [S-278].
- Registry inventory and basic governance come with Microsoft 365 plans; observability, tool control, and the Graph registry API need E7 or Agent 365 [S-081].
- The Tools registry lists plugins, skills, MCP servers, and connectors [S-255].
- Activity metrics don't list Cowork [S-382].

**Purview**
- CopilotInteraction audit records carry the plugin used (`AISystemPlugin`) and accessed resources [S-103].
- Admin agent events include BlockedAgent [S-381]. Cowork audit covers plugin changes and browser tasks [S-100].
- MCP-specific audit fields are not documented (verified 2026-11-20).
- DLP for the Copilot and Cowork location covers prompts, labeled content, and web search; DLP for plugin, MCP, or connector content is not documented [S-101].
- DSPM includes an AI inventory with Agent 365 [S-112].

**Decision**
- The one-inventory rule lives here; section 06 links to it.
- Integration records reuse the section 04 lifecycle stages and cadences.
- Service levels and resilience by tier, with the business-critical classification.
- Operating signals:
  - gateway metrics;
  - HTTP 429 rates;
  - registry status;
  - audit events;
  - credit consumption.
- The page explains which Agent 365 and Purview capabilities support integrations, with license notes, and links sections 04 to 06 for configuration.

## R11 – ITSM integration (US5)

**Message center**
- `GET /admin/serviceAnnouncement/messages` (v1.0) with `ServiceMessage.Read.All`, delegated or application [S-371].
- Properties include services, category, severity, tags, and actionRequiredByDateTime; throttling limits apply [S-372].
- Planner sync is the built-in alternative [S-373]. No connector reads message content, so ITSM ingestion uses Graph [S-222].

**Access and credits**
- Cowork access exists only through a spending policy that selects Cowork, scoped by security groups [S-006], [S-045], [S-063].
- Group membership is automated with Graph v1.0 (application permission available) [S-379].
- Credit requests appear in Cost Management. Custom request policies redirect to an external URL; redirected requests show as "Handled externally", and the result isn't returned [S-065].
- The beta Cost Management API is delegated only, and approval doesn't assign credits [S-380].

**Containment**
- Admin center block, uninstall, and delete for agents and plugins [S-086], [S-084]. MCP server block disables all its tools [S-084]. Cowork plugin blocks apply to new conversations [S-126].
- Agent identity disable in Entra [S-374]; beta Graph update with application permission [S-375].
- Session revocation v1.0 [S-376]. Sentinel playbooks on Logic Apps [S-377].
- Package block API: beta, delegated only, needs an Agent 365 license [S-378].
- Defender real-time protection doesn't list Cowork [S-227].
- Power Automate approvals exist [S-383].

**Decision**
- Daily Message center pull through Graph into the ITSM tool; the platform owner triages; section 11 owns evaluation.
- Access requests:
  - self-service in the ITSM tool, with manager approval;
  - a module check (section 07);
  - Graph group membership adds the user to the spending policy group.
- Premium license requests use the same flow: the cost owner approves per the section 03 entitlement rules, and Graph group membership adds the user to the group-based licensing group. Premium onboarding is tracked, not gated (analysis decision 2026-11-20).
- Credit requests are redirected to the ITSM tool for cost owner approval, with a recorded manual assignment step in the admin center.
- Containment, Critical severity: automatic, using generally available paths (session revocation, removal from the Cowork spending policy group, Sentinel or Logic Apps orchestration) and beta APIs labeled beta (user decision 2026-11-20).
  - The package block API runs under the incident owner's delegated sign-in because it has no application permission.
  - Pages state Microsoft's note that beta APIs aren't supported in production use.
- Lower severities: the playbook prepares the actions and the incident owner approves them.
- Power Automate and Azure Logic Apps are optional examples (the organization's choice).
- Automation identities (analysis decision 2026-11-20):
  - each ITSM automation is a custom integration component (automation workflow) with an integration record and a managed identity, High tier (app-only writes); the containment playbook keeps the High service level with a second region, while request and intake automations record a Medium service level;
  - group changes use a role scoped to an administrative unit that holds only the spending policy and licensing groups [S-384], instead of tenant-wide `GroupMember.ReadWrite.All`; new groups are added to the unit when created;
  - the containment identity is separate, used only by the playbook, and alerted on use;
  - Message center intake stays read-only;
  - at authoring, verify on Learn that administrative-unit-scoped roles can be assigned to a service principal or managed identity.

## R12 – Worked examples (US6)

- **Decision**: Four examples (FR-019), each as a worked-example table plus a product diagram:
  1. Manufacturing field service (facilities technician, Copilot Chat per section 03).
     - An approved agent grounded on a synced connector to the maintenance system, through the Microsoft Graph connector agent.
     - Billed under the section 03 pay-as-you-go policy for Copilot Chat agents; pay-as-you-go tenants get connector grounding in agents only [S-330].
     - Read-only; Medium tier (internal data) (analysis decision 2026-11-20).
  2. Financial services compliance evidence (compliance officer, Cowork, federated connector plus Purview audit, High tier, template mandatory).
  3. Public sector or construction bid management (bid manager, Cowork, vendor-hosted MCP server for the tender portal, drafts only); High tier (write-capable vendor MCP server), workflow design template mandatory (analysis decision 2026-11-20).
  4. Professional services customer briefing (sales account manager).
     - CRM through a Microsoft-built connector (primary path); Medium tier for the read-only path, High where CRM content is labeled confidential (analysis decision 2026-11-20).
     - Variant: the CRM's own assistant calls the Work IQ API. That is a non-Microsoft AI tool, so it needs the section 06 vendor review, at least Medium tier, and delegated identity, and it is billed in Copilot Credits (analysis decision 2026-11-20).
- Each example links personas (07), entitlement (03), tier (04), controls (05), extension type (06), wave (07), and KPIs (09).
- An adaptation paragraph explains how to adapt the closest example to another industry; full industry catalogs stay organization-specific.

## R13 – Icons and diagrams

- Official sets in the ignored `docs/assets/icons/`:
  - Azure [S-005]: API Management, Container Apps environments, Function Apps, App Services, Key Vaults, Managed Identities, Private Endpoints, Virtual Network Gateways, ExpressRoute Circuits, On-premises Data Gateways, Monitor, Application Insights, Log Analytics, Sentinel, Logic Apps, Cost Management, Bot Services, Foundry Agent Service;
  - Azure identity icons [S-005]: Entra Global Secure Access, Entra Internet Access, Entra Private Access, Managed Identities;
  - Microsoft Entra [S-003]: Microsoft Entra ID, Microsoft Entra Internet Access, Microsoft Entra Private Access;
  - Power Platform [S-073]: Agent 365, Power Automate;
  - Microsoft 365 generic glyphs [S-002].
- Products without an official icon in these sets (Microsoft 365 Copilot, Copilot Cowork, Microsoft Purview, Defender for Cloud Apps, Message center, the ITSM tool, business systems) use labeled neutral shapes or generic glyphs, listed in each Legend.
- Copilot Studio icons are not used.
- **Decision**: D-08-01 to D-08-25 in reading order:
  - index: 01–02;
  - integration-patterns: 03–04;
  - reference-designs: 05–06;
  - tenant-and-environments: 07–08;
  - network-runbook: 09–10;
  - identity-runbook: 11–12;
  - workflow-design: 13–14;
  - hosting-architecture: 15–16;
  - integration-operations: 17–18;
  - itsm-integration: 19–20;
  - worked-examples: 21 (generic), 22–25 (one per example).

  `integration-landscape.drawio.svg` is deleted. The diagram index rows D-08-01 and D-08-02 are replaced.

## R14 – Cross-section edits and registers

**Section 09 KPI definitions** (no new ids)
- REL-L adds "custom integration components with monitoring, a runbook, and a recovery test".
- REL-O adds "custom integration component availability against the recorded service level; integration error rate".
- COS-O adds "metered integration consumption per completed task".

**Section 10 "Integration evidence:" clauses** (3–12 words)

| Stage | Clause |
|---|---|
| Foundation | network and identity runbooks verified; integration inventory started |
| Controlled pilot | pilot integrations recorded with owner, tier, and reference design |
| Production | tier service levels monitored, recovery tested, inventory complete |
| Scale | shared hosting platform and reference designs reused across units |
| Agentic enterprise | High-tier workflow designs current; containment playbooks tested |

**Section 03**: a short "Microsoft 365 Multi-Geo add-on" subsection on `purchasing-and-bundles.md` [S-318] (analysis decision 2026-11-20).

**Integration evidence**: the overview hosts the table "Stage | Evidence (section 10 clause) | How to produce it (section 08 page) | Owner", linking section 10 (analysis decision 2026-11-20).

**Pointer links**
- The section 06 catalog page links to the integration inventory rule.
- The section 04 autonomy policy row links to "AI prepares, the system approves".

**Deferred entries**

Resolved:
- 02: topology; network.
- 03: industry persona catalogs, at example level.
- 04: approval workflow automation.
- 05: network blocking; runbooks; Conditional Access set; containment.
- 06: Azure hosting and runtime operations (connectors-and-actions, extension-types, index); worked examples (index, maker-enablement, publishing-and-catalog, release-pipeline); worked connector examples.
- 07: industry items, at example level; ticket integration.
- 11: Message center intake.

Re-pointed: the model selection part of the extension-types entry goes to `11-continuous-evaluation`.

Section 08's own new pages carry "Deferred:" entries to sections 09 to 11 (for example integration KPI dashboards to 09, integration roadmap sequencing to 10, model selection and preview pattern evaluation to 11). The contributing follow-up table is updated to match.

**Registers**
- Glossary terms (R2).
- Sources S-308 to S-384 (reserved; register only cited ids).
- Diagram index D-08-01 to D-08-25.
- Decision records:
  - DR-085: pattern catalog and reuse before build, with the synced connector rule.
  - DR-086: platform foundations: scoped test audience, Multi-Geo with EU Data Boundary precedence, TLS bypass, tenant restrictions as the organization's choice.
  - DR-087: hosting model, central API gateway, vendor-hosted direct connection, on-premises access, hosting region.
  - DR-088: service levels, resilience, business-critical classification, metadata-only logging, no response-time target.
  - DR-089: one integration inventory (section 06 catalog scope extension).
  - DR-090: "AI prepares, the system approves" and the High-tier template.
  - DR-091: reverse direction and multi-agent hand-offs where documented (supersedes preview-only).
  - DR-092: ITSM automation defaults, including beta containment APIs.
  - DR-093: content placement, terms, and diagram replacement.
- Traceability rows for integration products.
- Revalidation items: Work IQ API tools in preview, Retrieval API pay-as-you-go, API Management MCP status, Functions self-hosted MCP preview, tenant restrictions data plane, beta Graph APIs (agent identity, package block, cost management), Message center Planner connector preview, Cowork network endpoints, Multi-Geo and EU Data Boundary, Copilot Managed Runtime status.

## Gaps (not documented by Microsoft, verified 2026-11-20)

- Synced connector connection and item quotas.
- Multi-Geo behavior of synced connectors.
- Federated connector processing location.
- Cowork storage by Preferred Data Location.
- Cowork WebSocket requirement (Cowork uses SSE).
- Cowork host app in the Conditional Access Office 365 group.
- Host limits for non-Cowork MCP calls.
- MCP-specific audit fields.
- DLP for plugin or MCP content.
- An admin notification for new credit requests.
- A connector that reads Message center content.
- Agent-to-agent hand-off in Cowork.
- General availability wording for API Management MCP; pages carry no preview label.

## Inconsistencies to state on the pages

- The Optimize, Allow, and Default names are used on some network pages but not others.
- Cowork residency is framed three ways.
- The Multi-Geo minimum is "at least 5%" on one page and "more than 5%" on another.
- API key support differs across S-137, S-138, and S-125.
- Copilot Managed Runtime has a preview label in the register but none on Learn.
- S-163 still says federated connectors are read-only, while S-164 documents write tools.
