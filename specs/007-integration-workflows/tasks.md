# Tasks: Integration and Workflows

**Input**: Design documents from `/specs/007-integration-workflows/`

**Prerequisites**: [plan.md](./plan.md), [spec.md](./spec.md), [research.md](./research.md), [data-model.md](./data-model.md), [contracts/](./contracts/), [quickstart.md](./quickstart.md)

**Tests**: No test-first tasks were requested. Quality is enforced by `tools/validate-docs.ps1` and the reader tests in [quickstart.md](./quickstart.md).

**Organization**: Tasks are grouped by user story. All commits and the PR title use Conventional Commits (`type(scope): description`).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependency on an incomplete task)
- **[Story]**: User story the task belongs to (US1–US6)

## Authoring rules that apply to every content task

- **Page contract.** Pages in `docs/08-integration-workflows/` follow [contracts/integration-page.md](./contracts/integration-page.md):
  - front matter with `section: 08-integration-workflows`, `status: foundation`, `audience` from the glossary roles, `last-reviewed` set to the authoring date, and `diagram-style: reference`;
  - the ten required headings in order;
  - a Summary of at most 150 words;
  - 3–7 concise recommendations;
  - at least one `Deferred: <topic> (deepen in <section or annex>)` entry (the deferred topics per page are listed in each page task);
  - a link back to `./index.md` in Related sections;
  - Microsoft Learn references with `[S-nnn]` ids.
- **Length.** About 400–900 words outside Diagrams and References; the limit is aspirational. A page, including an edited page in another section, may exceed 900 words only with a one-sentence `length-justification` in its front matter stating the added value (FR-006).
- **Diagrams.** Each page has one generic Mermaid diagram and one product-specific `.drawio.svg`; the worked examples page has four product diagrams. Product diagrams follow the reference style of `specs/002-licensing-cost-management/contracts/reference-diagram.md`:
  - white canvas, titled boundary boxes, official icons with the product name beneath, numbered markers, and a `**Steps**:` list that matches the markers;
  - Legend, Caption, Description, and Sources; the **Legend lists only the icon sets and icon gaps that diagram actually shows**;
  - generated with the session-local helper `gen_reference.py` (kept outside the repository); render a PNG and review it visually before use;
  - ids follow reading order (research R13): index D-08-01/02, integration patterns 03/04, reference designs 05/06, tenant and environments 07/08, network runbook 09/10, identity runbook 11/12, workflow design 13/14, hosting architecture 15/16, integration operations 17/18, ITSM integration 19/20, worked examples 21 (generic) and 22–25 (one product diagram per example);
  - hosting and network diagrams show the trust boundaries: Microsoft 365 service boundary, the organization's Azure subscription, on-premises, vendor services.
- **Tables.** Use the formats in [contracts/integration-artifacts.md](./contracts/integration-artifacts.md). Keep cells short; table text counts toward length.
- **North Star defaults.** Label each "North Star default, adjustable" on its single home page only; other pages link to the home page:
  - preference order, home `integration-patterns.md`: "reuse before build": 1) built-in Microsoft 365 capability; 2) Microsoft-built Copilot connector; 3) vendor-hosted MCP server or vendor connector after the section 06 vendor review; 4) organization-built MCP server or connector (a custom integration component), only when no earlier option meets the decision criteria;
  - synced connector rule, home `integration-patterns.md`: items are indexed with permissions mapped from the source; content whose permissions can't be mapped may be indexed for everyone only if the content owner confirms it's meant for all employees and it holds no High-sensitivity (confidential or regulated) data (section 04); otherwise the design uses live fetch with the user's identity or leaves the source out of scope. Access mode can't be changed after the connection is created [S-331], so the rule applies at design time;
  - reverse direction, home `integration-patterns.md`: organization-built apps and custom-engine agents use Microsoft 365 data through the Work IQ API or the Copilot Retrieval API with the user's delegated identity; non-Microsoft AI tools only after a vendor review and never below Medium tier; each consumer has an integration record, and admin consent to the Work IQ API or Retrieval API permissions [S-337] is granted only after the record exists; section 04 tiers apply; billing links section 03; preview items labeled;
  - multi-agent hand-offs, home `integration-patterns.md`: allowed in production where Microsoft documents them (connected agents in declarative agents [S-346]; Work IQ agent-to-agent endpoint [S-335], [S-338]), under the normal section 04 risk-tier rules; hand-offs that are undocumented or labeled preview (for example in Cowork) are evaluated by section 11 before production use;
  - test environments, home `tenant-and-environments.md`: extensions, custom integration components, and integration changes are tested with a scoped test audience in the production tenant using nonproduction data (test instances of business systems and nonproduction hosting environments); a dedicated test tenant only when justified (for example High-tier custom integration components or tenant-level changes that can't be scoped to a test audience), with the justification recorded; Conditional Access changes start in report-only mode;
  - Multi-Geo, home `tenant-and-environments.md`: every multinational organization (users in several countries) uses Microsoft 365 Multi-Geo, except where the organization relies on the EU Data Boundary: Multi-Geo customers are not in scope for the EU Data Boundary [S-318], so the EU Data Boundary takes precedence and Multi-Geo is used only after the security and compliance reviewer accepts losing EU Data Boundary scope, recorded as a decision; the Multi-Geo cost links section 03;
  - TLS bypass, home `network-runbook.md`: bypass TLS inspection and proxy authentication for the Microsoft 365 endpoints Copilot and Cowork use, including WebSocket connections and Cowork's long-lived streaming connections, per Microsoft's network principles [S-308], [S-310]; data controls stay in Purview and DLP (section 05); decrypting the sign-in domains for tenant restrictions header insertion is the one exception Microsoft documents [S-319], used only if the organization chooses that option (identity runbook);
  - "AI prepares, the system approves", home `workflow-design.md` (section 08 is the single home; the section 04 autonomy policy links here): for consequential changes in a system of record (for example financial postings, HR record changes, customer commitments, or any change the system's own controls require approval for), Copilot and Cowork create drafts or requests, and the system's existing approval and segregation-of-duties controls are never bypassed; the user's Cowork approval is enough only for non-consequential changes; the workflow design template is mandatory before go-live for High-tier workflows and optional for all others;
  - hosting model, home `hosting-architecture.md`: the default is a shared hosting platform operated by the platform team (central API gateway, shared monitoring and networking, components deployed through the section 06 release pipeline); business units may host their own custom integration components when they follow the reference architecture, publish them through the central API gateway, meet the tier service levels, and have an integration record; custom-engine agents' messaging endpoints are also fronted by the central API gateway where the channel lets the organization set the endpoint (Azure Bot Service with the Microsoft 365 Agents SDK calls the gateway, which forwards to the agent) [S-343], while Foundry-published agents use Foundry's managed channel [S-344], and in both cases their calls to organizational systems and tools go through the gateway; any other hosting needs a section 04 exception; vendor-hosted MCP servers are connected directly, not through the central API gateway, and are governed by the section 06 vendor review, admin center tool approval, the Agent 365 tools registry, and Purview DLP;
  - on-premises access, home `hosting-architecture.md`: on-premises systems are never exposed directly to the internet; synced connectors use the Microsoft Graph connector agent [S-328]; live access goes through a custom integration component behind the central API gateway over private connectivity (site-to-site VPN or ExpressRoute) [S-362], [S-363];
  - hosting region, home `hosting-architecture.md`: the same geography as the data the component processes (the tenant's primary data location or, for Multi-Geo, the satellite geography of the users served); cross-geography or global services need a recorded section 04 exception with a section 05 residency check;
  - logging, home `hosting-architecture.md`: metadata only by default (operation, status, latency, correlation id, pseudonymous user id); content logging (prompts, tool inputs and outputs) only temporarily for troubleshooting, approved by the security and compliance reviewer, 30-day retention, automatic switch-off;
  - one inventory, home `integration-operations.md` (section 08 is the single home; the section 06 catalog page links here): every integration (Microsoft-built connector, vendor-hosted MCP server or vendor connector, custom integration component, or reverse-direction consumer) gets an integration record, a governance record in the section 06 catalog (owner, risk tier, business-critical classification, service level, hosting model, recertification date), linked to its Agent 365 registry entry where one exists;
  - service levels and resilience, home `integration-operations.md`: custom integration components by risk tier: Low best effort; Medium 99.5% monthly availability, recovery within 1 business day, monitored in business hours; High 99.9% monthly availability, recovery within 4 hours, monitored around the clock; zone redundancy in one region is the default for every tier; High-tier components and components a business-critical process depends on also enable a second region in the same geography, covered by the recovery test; business-critical follows the organization's existing business impact analysis or business continuity classification, recorded by the business owner in the integration record and confirmed by the platform owner; automation workflows follow the service level recorded in their integration record per the automation identities default (link `itsm-integration.md`); no North Star response-time target: components stay within documented host limits (for example under 30 seconds per Cowork MCP call [S-125]);
  - Message center intake, home `itsm-integration.md`: an automated daily pull of posts for in-scope services (Microsoft 365 Copilot, Copilot Chat, Cowork, Agent 365, and related Purview features) through the Message center API [S-371] into the ITSM tool; one record per relevant post, tagged by service and action-required date; the platform owner triages; section 11 owns evaluation criteria and targets;
  - access, license, and credit requests, home `itsm-integration.md`: a self-service request in the ITSM tool; the manager approves; the flow checks Cowork module completion (section 07) and adds the user to the spending policy group automatically through Microsoft Graph group membership [S-379]; for Microsoft 365 Copilot (Premium) license requests, the cost owner approves per the section 03 entitlement rules and the flow adds the user to the group-based licensing group (link `../03-licensing-and-cost/license-lifecycle.md`), with Premium onboarding (section 07) tracked, not gated; credit requests are redirected from the admin center to the ITSM tool through a custom request policy for the cost owner's approval [S-065], and the admin then assigns the credits in the admin center (the result isn't returned automatically); every decision is recorded;
  - containment, home `itsm-integration.md`: blocking runs automatically only for Critical-severity detections (section 05), with immediate notification and review; for lower severities the playbook prepares the blocking actions and the incident owner approves them. Automation paths: generally available (session revocation [S-376], removal from the Cowork spending policy group [S-379], Microsoft Sentinel or Azure Logic Apps orchestration [S-377]) and beta (agent identity disable [S-375]; package block [S-378], which is delegated only, so it runs under the incident owner's sign-in), with beta APIs labeled beta and Microsoft's note that beta APIs aren't supported in production use;
  - automation identities, home `itsm-integration.md`: each ITSM automation is a custom integration component (an automation workflow) with an integration record and a managed identity, High tier because it writes with app-only permissions (section 04). The containment playbook keeps the High service level with a second region; request and intake automations record a Medium service level in their integration record, because a short delay doesn't stop business. Group changes use a role scoped to an administrative unit that holds only the spending policy and licensing groups [S-384], instead of tenant-wide `GroupMember.ReadWrite.All`; new groups are added to the unit when they are created. The containment identity is separate, used only by the playbook, and alerted on use. Message center intake stays read-only (`ServiceMessage.Read.All`). At authoring, verify on Learn that administrative-unit-scoped roles can be assigned to a service principal or managed identity, and state the status.
- **Organization's choice.** Label "the organization's choice" wherever Microsoft sets no requirement:
  - Azure services and tiers (API Management, Container Apps, Functions, App Service, Key Vault, Monitor, Application Insights);
  - Power Automate and Azure Logic Apps (optional examples only; Copilot Studio and its agent flows stay out of scope);
  - the ITSM tool;
  - the tenant restrictions option (universal tenant restrictions v2 through Global Secure Access, or proxy header injection; no default);
  - cost attribution for hosting and metered integration costs (showback by component tags [S-370], central funding of the shared platform, or chargeback under the section 03 option; no default).
- **Terms.** Use "integration" for anything in the one inventory (including reverse-direction consumers) and "custom integration component" for an MCP server, custom-engine agent, connector back end, or automation workflow that the organization or a business unit builds and hosts (service level, hosting, region, logging, and resilience rules apply only to these). Never use "custom component", "organization-hosted component", or "organization-built component". Other canonical names:
  - Microsoft 365 Copilot; Copilot Chat; Copilot Cowork (short: Cowork); Microsoft Agent 365;
  - Copilot connectors (synced, federated); Microsoft Graph connector agent (first mention per page; afterwards "connector agent"); Work IQ; Work IQ API; Copilot Retrieval API;
  - Microsoft Entra ID; Microsoft Entra Agent ID; tenant restrictions v2; Global Secure Access;
  - Microsoft Purview; Microsoft Defender for Cloud Apps; Microsoft Sentinel; Azure API Management;
  - central API gateway; shared hosting platform.

  Front matter `audience` values use glossary roles only (for example enterprise architect, platform owner, maker/developer, security and compliance reviewer, operations and support, business owner, program lead, cost owner); no new canonical roles. "Application owner" is used descriptively, as in section 06.
- **Single homes.** Link, never restate:
  - licensing, credits, budgets, spending policies: `../03-licensing-and-cost/` (`entitlements-and-license-planning.md`, `spending-policy-patterns.md`, `credit-budgeting-and-forecasting.md`, `usage-tracking-and-showback.md`);
  - risk tiers, approvals, decision rights, lifecycle, autonomy policy: `../04-governance-operating-model/` (`risk-tiers.md`, `approvals-and-exceptions.md`, `decision-rights-and-forums.md`, `agent-and-extension-lifecycle.md`, `policy-framework.md`);
  - control requirements, identity and access controls, data protection, residency commitments, shadow AI, incident response: `../05-security-compliance-responsible-ai/` (`control-baseline.md`, `identity-and-access.md`, `data-protection.md`, `compliance-and-privacy.md`, `incident-response.md`, `agent-and-extension-security.md`, `threat-protection.md`);
  - extension types, build, release, connectors and actions, threat model, publishing and catalog, testing: `../06-extensibility/` (`extension-types.md`, `build-standard.md`, `release-pipeline.md`, `connectors-and-actions.md`, `extension-threat-model.md`, `publishing-and-catalog.md`, `testing-and-operations.md`);
  - support tiers, personas, adoption waves, training: `../07-adoption-change/` (`support-and-feedback.md`, `personas-and-scenarios.md`, `adoption-strategy.md`, `training-curriculum.md`);
  - KPI definitions: `../09-measurement-kpis/index.md`; stage gates: `../10-roadmap-maturity/index.md`; feature evaluation and model selection: `../11-continuous-evaluation/index.md`.

  Verify the target file exists before linking.
- **Verification.** Verify every product claim on Microsoft Learn on the authoring date, using the facts in [research.md](./research.md) (R3–R12) and the session research reports. Cite with `[S-nnn]`; label preview, beta, rolling-out, or limited items with status and date; where Microsoft is silent write "not documented by Microsoft (verified <date>)". State these conflicts on the page that uses the fact, with the verification date:
  - the network principles page no longer uses the Optimize, Allow, and Default names, while the endpoints web service still does [S-308], [S-313];
  - Cowork residency is framed as "same as Copilot" [S-006] but committed by the tenant's Default Geography [S-105], while Copilot uses the user's Preferred Data Location [S-314];
  - the Multi-Geo minimum is stated as at least 5% of eligible users [S-318];
  - API key support differs: not for declarative-agent MCP plugins [S-138], listed but not yet available in Cowork [S-125];
  - the connectors overview still describes federated connectors as read-only, while the federated connectors page documents write tools with user approval [S-163], [S-164];
  - API Management MCP pages carry no preview label but don't state general availability [S-350].
- **Licensing labels.** State the license each integration capability needs, with source; prices and plans link to section 03:
  - synced connector indexing at no extra cost for Microsoft 365 licensed tenants; Copilot grounding on connectors needs a Microsoft 365 Copilot license or Microsoft 365 E7; pay-as-you-go tenants get connector grounding in agents only, billed under the section 03 pay-as-you-go policy for Copilot Chat agents; federated connectors aren't supported with pay-as-you-go [S-330];
  - Work IQ API billed in Copilot Credits, independent of Copilot licensing [S-043], [S-338];
  - Copilot Retrieval API at no extra cost for Copilot-licensed users [S-340]; pay-as-you-go for unlicensed users in preview, SharePoint and connectors only [S-341];
  - tenant restrictions v2 needs Microsoft Entra ID P1 or P2 [S-319]; the compliant network condition needs Global Secure Access licensing [S-321];
  - Conditional Access for agents needs Microsoft 365 E7, or Agent 365 with Entra P1 or Microsoft 365 E3 [S-322];
  - Agent 365 observability, tool control, and the Graph registry API need E7 or Agent 365; registry inventory and basic governance come with Microsoft 365 plans [S-081]; the Package Management API needs an Agent 365 license [S-378];
  - Defender for Cloud Apps blocking needs Defender for Endpoint with Network Protection [S-323];
  - Multi-Geo is an add-on per satellite user [S-318].
- **Placeholders and confidentiality.** Runbooks, the Conditional Access table, and hosting tables use `<placeholders>` only: no tenant identifiers, IP ranges, app IDs other than those Microsoft publishes, secrets, or customer data. Third-party business systems are named by category only; never name an ITSM, CRM, or ERP vendor as a requirement.
- **Icons.** Official icons only:
  - Azure set (S-005): API Management Services, Container Apps Environments, Function Apps, App Services, Key Vaults, Managed Identities, Private Endpoints, Virtual Networks, Virtual Network Gateways, ExpressRoute Circuits, On-Premises Data Gateways, Monitor, Application Insights, Log Analytics Workspaces, Azure Sentinel, Logic Apps, Cost Management, Bot Services, Foundry Agent Service, Microsoft Defender for Cloud, Entra Global Secure Access, Entra Internet Access, Entra Private Access;
  - Microsoft Entra set (S-003);
  - Power Platform set (S-073): Agent365_scalable and PowerAutomate_scalable only; never Copilot Studio;
  - Microsoft 365 generic glyphs (S-002), for example `People`, `Person`, `Building`, `Building Cloud`, `Building Multiple`, `Desktop Tower`, `Laptop`, `Cloud`, `Globe`, `Database`, `Document`, `Document Lock`, `Lock Closed`, `Lock Shield`, `Key`, `Settings`, `Search`, `Mail`, `Mail Alert`, `Chat`, `Headset`, `Bot`, `Apps`, `Clipboard Task List`, `Task List Square`, `Wrench`, `Toolbox`, `Shield Error`, `Clock`, `Data Trending`, `Checkmark Circle`, `Map`.

  Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, Microsoft Purview, Microsoft Defender for Cloud Apps, the Microsoft 365 admin center, Message center, Work IQ, the ITSM tool, and business systems have no official icon in these sets: use a generic glyph or labeled neutral shape and say so in the Legend.
- **Scope.** Copilot Studio appears only as a scope statement. Commercial cloud is assumed; government and sovereign cloud differences are caveats.
- **Links.** Link only to pages that already exist when the task runs, except sibling pages in section 08 listed in the plan. Per-story validation fixes failures in the story's own files but keeps broken links to sibling section 08 pages that a later story creates (never delete them to pass validation); they must resolve by T046 (0 failures).
- **Shared files.** These are edited by one task at a time, so tasks touching them are not `[P]`:
  - `docs/12-appendix/*.md`;
  - the pages of sections 02 to 07, 09, 10, and 11;
  - `docs/contributing.md` and `docs/README.md`.
- **Deferred entries in other sections.** When a task resolves a `Deferred: … (deepen in 08-integration-workflows)` entry, replace it with a pointer line to the new section 08 page (for example `- Covered in [Network runbook](../08-integration-workflows/network-runbook.md).`). Keep at least one `Deferred: <topic> (deepen in <target>)` entry on the page. If the resolved entry was the last one, add `Deferred: <remaining organization-specific part> (deepen in an organization-specific annex, outside the North Star)`, with the wording given in the task.
- **Sources.** Reserved ids S-308 to S-384 are in the session file `sources-007-rows.json` (titles, URLs, notes from [research.md](./research.md)). The register task of the story whose pages first cite a source adds that row with the session-local helper `sources_007.py` (inserted in numeric order after S-307, retrieval date 2026-11-20), so no source is ever uncited. Unused reserved ids are never registered. Add `08` to the `Used in` column of reused sources when first cited.

---

## Phase 1: Setup

- [X] T001 Confirm the setup for `docs/assets/icons/` and the session-local helpers:
  - the branch is `007-integration-workflows`, and `git check-ignore -v docs/assets/icons/azure` reports the icons as ignored;
  - these icons exist: `docs/assets/icons/azure/Azure_Public_Service_Icons/Icons/integration/10042-icon-service-API-Management-Services.svg`, `.../other/02989-icon-service-Container-Apps-Environments.svg`, `.../compute/10029-icon-service-Function-Apps.svg`, `.../security/10245-icon-service-Key-Vaults.svg`, `.../identity/10227-icon-service-Managed-Identities.svg`, `.../networking/10063-icon-service-Virtual-Network-Gateways.svg`, `.../networking/10079-icon-service-ExpressRoute-Circuits.svg`, `.../identity/03309-icon-service-Entra-Global-Secure-Access.svg`, `.../security/10248-icon-service-Azure-Sentinel.svg`, `.../integration/02631-icon-service-Logic-Apps.svg`, and `docs/assets/icons/powerplatform/Agent365_scalable.svg`;
  - the session-local helper `gen_reference.py` runs on a sample spec;
  - create the session-local register helper `sources_007.py` from `sources_006.py`, with the rows path `sources-007-rows.json`, retrieval date `2026-11-20`, and default `Used in` `08`.
- [X] T002 Commit the spec artifacts in `specs/007-integration-workflows/` with `docs(spec): add integration and workflows spec, plan, and tasks`

---

## Phase 2: Foundational (Blocking Prerequisites)

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [X] T003 Update `docs/12-appendix/glossary.md` (terms only, no new roles). Fill the "Preferred name" and "Deprecated or avoided synonyms" columns for every new term (for example `Custom integration component`: avoid "custom component", "organization-hosted component", "organization-built component"):
  - add `Integration`: anything in the North Star integration inventory (a Microsoft-built connector, a vendor-hosted MCP server or vendor connector, a custom integration component, or a reverse-direction consumer, meaning an organization app or non-Microsoft AI tool using the Work IQ API or Copilot Retrieval API); each has one integration record;
  - add `Custom integration component`: an MCP server, custom-engine agent, connector back end, or automation workflow (for example an ITSM automation) that the organization or a business unit builds and hosts; service level, hosting, region, logging, and resilience rules apply only to these;
  - add `Integration record`: the governance record of an integration in the section 06 catalog (owner, risk tier, business-critical classification, service level, hosting model, recertification date, Agent 365 registry link, vendor review, consented API permissions, billing link);
  - add `Integration pattern`: one of the North Star ways a workflow reaches a system (for example synced connector, federated connector, remote MCP server, Cowork delegated work, custom-engine agent, Microsoft 365 grounding in other apps) [S-163], [S-164];
  - add `Central API gateway`: the North Star single entry point that publishes custom integration components (MCP servers, connector back ends, and custom-engine agent messaging endpoints where the channel allows), validates tokens, applies policies, and logs metadata (for example Azure API Management, the organization's choice) [S-350];
  - add `Shared hosting platform`: the North Star default hosting platform for custom integration components, operated by the platform team;
  - add `AI prepares, the system approves`: the North Star rule that consequential changes in a system of record are created as drafts or requests that pass the system's own approval and segregation-of-duties controls;
  - add `Reuse before build`: the North Star preference order for connecting a system (built-in capability, Microsoft-built connector, vendor-hosted option after vendor review, then a custom integration component);
  - add `Business-critical integration`: an integration that a process classified as business-critical in the organization's business impact analysis depends on;
  - add `Microsoft Graph connector agent`: Microsoft's agent, installed on a Windows host in the source network, that synced Copilot connectors need for on-premises sources; short form "connector agent"; avoid "on-premises connector agent" [S-328];
  - add `Microsoft 365 grounding in other apps`: the reverse-direction pattern in which the organization's apps or non-Microsoft AI tools use Microsoft 365 data through the Work IQ API or the Copilot Retrieval API with the user's delegated identity [S-334], [S-340].
- [X] T004 Register the sources cited by the glossary and the decision log with `sources_007.py add`: S-318, S-328, S-334, S-338, S-340, S-346, S-350 (from `sources-007-rows.json`). Add `08` to `Used in` for S-163 and S-164 if missing. Other new sources are added by each story's register task.
- [X] T005 Add decision records to `docs/12-appendix/decision-log.md` (next sequential ids from DR-085), citing only sources already in the register. Each record's **Affects** line lists section folders only (for example `04-governance-operating-model`, `06-extensibility`, `08-integration-workflows`, `12-appendix`); diagram ids appear only in the Decision text, because D-08-03 to D-08-25 don't exist when T006 runs:
  - **DR-085 Integration pattern catalog and reuse before build**: ten patterns; the preference order; the synced connector rule for unmappable permissions [S-163], [S-164];
  - **DR-086 Platform foundation defaults**:
    - scoped test audience in production, with a dedicated test tenant only when justified;
    - Multi-Geo for multinational organizations with EU Data Boundary precedence (Multi-Geo customers are not in scope for the EU Data Boundary; Multi-Geo only after the security and compliance reviewer accepts the loss; decided 2026-11-20) [S-318];
    - the Multi-Geo license facts in a short add-on subsection on the section 03 purchasing page (decided 2026-11-20);
    - TLS inspection and proxy authentication bypass for Microsoft 365 endpoints;
    - tenant restrictions as the organization's choice between Global Secure Access and proxy header injection;
  - **DR-087 Hosting model**:
    - shared hosting platform and central API gateway [S-350], which also fronts custom-engine agent messaging endpoints where the channel allows (Azure Bot Service), while Foundry-published agents use Foundry's managed channel, with tool calls through the gateway;
    - business-unit hosting under conditions;
    - vendor-hosted MCP servers connected directly;
    - on-premises systems never exposed directly;
    - hosting region in the geography of the data processed;
  - **DR-088 Operating defaults**:
    - service levels by tier;
    - zone redundancy with a second region for High-tier and business-critical components;
    - business-critical classification from the business impact analysis;
    - metadata-only logging;
    - no response-time target beyond documented host limits;
  - **DR-089 One integration inventory**: extends the section 06 catalog scope (previously extensions published to the organization) to every integration through integration records, including reverse-direction consumers (admin consent only after the record exists). Section 08 is the single home of the rule; the section 06 catalog page links to it;
  - **DR-090 "AI prepares, the system approves"**: the rule, and the workflow design template being mandatory for High-tier workflows. Section 08 is the single home; the section 04 autonomy policy links to it;
  - **DR-091 Reverse direction and multi-agent hand-offs**:
    - Microsoft 365 grounding in other apps (Work IQ API, Copilot Retrieval API) with delegated identity, and vendor review for non-Microsoft AI tools [S-334], [S-338], [S-340];
    - multi-agent hand-offs allowed in production where Microsoft documents them, under normal tiers. This supersedes the earlier preview-only clarification (decided 2026-11-20) [S-346];
  - **DR-092 ITSM automation defaults**:
    - daily Message center pull;
    - access and Premium license requests through Graph group membership (spending policy group; group-based licensing group);
    - credit requests redirected for cost owner approval;
    - containment automatic only for Critical severity, using generally available and beta APIs labeled beta (decided 2026-11-20);
    - automation identities: each automation is a High-tier custom integration component (automation workflow) with a managed identity; group writes through an administrative-unit-scoped role; a separate containment identity, alerted on use; the containment playbook keeps the High service level with a second region, while request and intake automations record Medium (decided 2026-11-20);
  - **DR-093 Integration content placement and diagram replacement**:
    - section 09: REL-L, REL-O, and COS-O extended;
    - section 10: an "Integration evidence:" clause per stage;
    - deferred entries resolved or re-pointed in sections 02 to 07 and 11, with model selection re-pointed to section 11;
    - pointer links from the section 06 catalog page and the section 04 autonomy policy;
    - a Microsoft 365 Multi-Geo add-on subsection on the section 03 purchasing page;
    - glossary terms "integration" and "custom integration component";
    - D-08-01 and D-08-02 replaced by D-08-01 to D-08-25, and `integration-landscape.drawio.svg` deleted.
- [X] T006 Run `pwsh -File tools/validate-docs.ps1` and confirm 0 failures before story work

**Checkpoint**: Glossary, first sources, and decisions ready

---

## Phase 3: User Story 1 - Choose the integration pattern for a workflow (Priority: P1) 🎯 MVP

**Goal**: Architects and platform owners pick one integration pattern per workflow and find a vendor-neutral reference design for common system categories.

**Independent Test**: For five sample workflows, a reader names pattern, identity model, extension type, and risk tier link for each (spec US1, SC-001).

- [X] T007 [P] [US1] Create `docs/08-integration-workflows/integration-patterns.md` (audience: enterprise architect, platform owner, maker/developer). It covers:
  - the pattern catalog table "Pattern | Use when | Data location | Identity | Hosts (status) | Cost (03) | Extension type (06) | Trade-off" with ten rows (FR-007):
    - in-app;
    - grounding through Microsoft Graph and Work IQ [S-043];
    - synced connector [S-163], [S-330], [S-331];
    - federated connector (generally available [S-220]; user identity, OAuth 2.0, no indexing; Researcher read-only; write tools need user approval) [S-164];
    - remote MCP server through a plugin or Cowork connector (Streamable HTTP, TLS 1.2+, under 30 seconds per Cowork tool call) [S-125], [S-137];
    - agent or plugin action (confirmation prompts) [S-257];
    - Cowork delegated multi-step work (user approves before sending, posting, or changing shared systems) [S-006];
    - custom-engine agent (organization provides orchestration, models, and hosting; Agents SDK with Azure Bot Service, or Foundry publishing) [S-263], [S-343], [S-344];
    - Microsoft 365 grounding in other apps (Work IQ API generally available since 2026-06-16, delegated only; Copilot Retrieval API v1.0 at no extra cost for Copilot-licensed users, with pay-as-you-go preview; documented in non-Microsoft AI tools such as ChatGPT; each consumer has an integration record, and admin consent [S-337] comes only after the record exists) [S-334], [S-338], [S-340], [S-341], [S-347];
    - multi-agent hand-off (connected agents, Work IQ A2A) [S-346], [S-335];
  - the decision method: numbered criteria (data location and sensitivity, freshness, read or write, identity model, host support, cost, risk tier) yielding exactly one recommended pattern, the connection option, and the section 04 tier link (FR-008);
  - the preference order, the synced connector rule, the reverse-direction rule, and the multi-agent rule, verbatim from the authoring rules (North Star default, adjustable, home here);
  - grounding through Microsoft Graph and Work IQ (FR-009): what each covers; that answers are trimmed to the user's permissions and depend on section 05 oversharing remediation (link `../05-security-compliance-responsible-ai/oversharing-remediation.md`); Work IQ API and Retrieval API billing (link `../03-licensing-and-cost/credit-budgeting-and-forecasting.md`); preview items (Work IQ MCP `retrieve` tool [S-336], Chat and Search APIs [S-339]);
  - the edge cases as short bullets:
    - data must not be copied into Microsoft Graph: live fetch or out of scope;
    - no connector or MCP endpoint: build a custom integration component, use an existing API through a plugin, or leave it out of scope, with the section 06 tier;
    - app-only permissions: a higher-risk design that needs the section 04 tier review;
    - a non-Microsoft AI tool asking for Microsoft 365 data: the reverse-direction rule;
  - "not documented" items: synced connector connection and item quotas; federated connector processing location (verified 2026-11-20) [S-332], [S-164];
  - generic diagram `D-08-03` (decision flow: need → stays in Microsoft 365? → read only? → data may be indexed? → user identity? → pattern, with the preference order);
  - deferred: "Evaluation of preview patterns and new Copilot APIs (deepen in 11-continuous-evaluation)".
- [X] T008 [US1] Create `docs/08-integration-workflows/diagrams/integration-patterns.drawio.svg` and embed it in `integration-patterns.md` as `D-08-04` with Steps, Legend, Caption, Description, and Sources (depends on T007):
  - **Boundaries**:
    - Microsoft 365 service boundary: Microsoft 365 Copilot and Copilot Cowork as labeled shapes, Microsoft Graph index and Work IQ as labeled shapes, Microsoft Entra ID icon;
    - organization's Azure subscription: API Management and Container Apps icons for a custom integration component;
    - vendor services: a vendor-hosted MCP server as a labeled shape;
    - line-of-business systems: Database glyph;
    - other apps: an organization app and a non-Microsoft AI tool (Apps glyph).
  - **Numbered steps**:
    1. Synced connector indexes items with ACLs.
    2. Federated connector reads live as the user.
    3. Cowork calls a remote MCP server (vendor-hosted, direct).
    4. Copilot calls a custom integration component through the central API gateway.
    5. Agent action writes with confirmation.
    6. An organization app calls the Work IQ API or Retrieval API with delegated identity.
- [X] T009 [P] [US1] Create `docs/08-integration-workflows/reference-designs.md` (audience: enterprise architect, platform owner, business owner). It covers:
  - the reference design table "System category | Pattern | Connection option | Identity | Controls (05) | Tier (04) | Owner", one row each for: customer relationship management, enterprise resource planning, IT service management, document and records management, human resources, communications, data and analytics platforms (FR-008). Vendor-neutral, applying the preference order from `integration-patterns.md`. Each row states whether a vendor-hosted MCP server is connected directly or a custom integration component is used; writes to systems of record follow "AI prepares, the system approves" (link `workflow-design.md`);
  - Microsoft-built versus partner connectors and their support models [S-329];
  - on-premises systems: the Microsoft Graph connector agent for synced connectors (Windows host, outbound 443, up to three connections per agent, no proxy authentication) [S-328], and live access through a custom integration component (link `hosting-architecture.md`);
  - links to the section 06 extension type and build rules (`../06-extensibility/extension-types.md`, `../06-extensibility/connectors-and-actions.md`) instead of restating them;
  - edge case bullet: a regulated business unit that needs stricter integration rules follows the section 05 regulated pattern (link `../05-security-compliance-responsible-ai/control-baseline.md`) and the section 04 tiers (link `../04-governance-operating-model/risk-tiers.md`);
  - a note that this resolves the per-system reference designs and connector selection catalog at category level; vendor-specific configurations stay organization-specific;
  - generic diagram `D-08-05` (system categories mapped to connection options);
  - deferred: "Vendor-specific connector and MCP configurations (deepen in an organization-specific annex, outside the North Star)" and "Integration usage dashboards (deepen in 09-measurement-kpis)".
- [X] T010 [US1] Create `docs/08-integration-workflows/diagrams/reference-designs.drawio.svg` and embed it in `reference-designs.md` as `D-08-06` (depends on T009):
  - **Boundaries**:
    - Microsoft 365 service boundary: Copilot and Cowork shapes, Microsoft Graph index;
    - organization's Azure subscription: API Management, Container Apps, Key Vault icons;
    - vendor SaaS: CRM with a vendor MCP server, as labeled shapes;
    - on-premises: ERP as a Database glyph, connector agent host as a Desktop Tower glyph, Virtual Network Gateway icon.
  - **Numbered steps**:
    1. A Microsoft-built connector indexes the document system.
    2. Cowork connects directly to the vendor CRM MCP server after vendor review.
    3. Copilot reaches the on-premises ERP through a custom integration component behind the central API gateway over VPN.
    4. The connector agent indexes an on-premises file share.
    5. A write to the ERP is created as a draft for approval in the ERP.
- [X] T011 [US1] Register and resolve in `docs/06-extensibility/connectors-and-actions.md`, `docs/12-appendix/diagram-index.md`, and `docs/12-appendix/source-register.md` (depends on T007–T010):
  - in `docs/06-extensibility/connectors-and-actions.md`, replace "Deferred: Worked connector examples per persona and industry (deepen in 08-integration-workflows)" with a pointer to `../08-integration-workflows/reference-designs.md` and `../08-integration-workflows/worked-examples.md`, keeping at least one Deferred entry (the Azure hosting entry is resolved in T029);
  - add `D-08-03` to `D-08-06` to `docs/12-appendix/diagram-index.md`;
  - add the new source ids cited by the US1 pages (for example S-328, S-329, S-330, S-331, S-332, S-335, S-336, S-337, S-339, S-341, S-343, S-344, S-347) with `sources_007.py add`, and `Used in` 08 for reused sources (for example S-006, S-043, S-125, S-137, S-220, S-257, S-263).
- [X] T012 [US1] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US1 files (keeping broken links to sibling section 08 pages, per the Links rule), and run SC-001 from `specs/007-integration-workflows/quickstart.md`

**Checkpoint**: US1 complete and independently reviewable (MVP)

---

## Phase 4: User Story 2 - Prepare the platform foundations (Priority: P1)

**Goal**: Platform owners and reviewers get the tenant, residency, network, and identity checklists and runbooks.

**Independent Test**: For a new office in another country, a reader completes the readiness checklists on the tenant and environments, network runbook, and identity runbook pages, in the order listed on the overview, with owner and single home per item (spec US2, SC-002).

- [X] T013 [P] [US2] Create `docs/08-integration-workflows/tenant-and-environments.md` (audience: platform owner, enterprise architect, security and compliance reviewer). It covers:
  - the environment topology table "Environment | Purpose | Data | Audience | When used": development (personal deployment), test (scoped test audience in production with nonproduction data; the default), production, dedicated test tenant (only when justified). It links the section 06 release pipeline (`../06-extensibility/release-pipeline.md`) and states the sandbox facts: Developer Program sandboxes since July 2026 allow add-on purchases [S-326]; Copilot licenses are a paid purchase; a Cowork trial in a sandbox is not documented [S-327];
  - the test environment default and the Multi-Geo default with EU Data Boundary precedence, verbatim from the authoring rules (North Star default, adjustable, home here). Multi-Geo licensing: add-on per satellite user, at least 5% of eligible users on an Enterprise Agreement, no small business or education plans [S-318]; cost link to the Multi-Geo add-on subsection of `../03-licensing-and-cost/purchasing-and-bundles.md` (added in T019);
  - the residency behavior table "Service or data | Where stored (Multi-Geo behavior) | Status (date) | Source":
    - Copilot and Copilot Chat interactions: the user's Preferred Data Location, else the Primary Provisioned Geography, stored per interacting user [S-314];
    - Cowork: commitment by the tenant's Default Geography country list; workspace files and skills under OneDrive and SharePoint residency; storage by Preferred Data Location not documented [S-105], [S-006];
    - Advanced Data Residency for Copilot interactions [S-315];
    - EU Data Boundary: Copilot is an EU Data Boundary service [S-232]; flex routing may infer outside it at peak [S-316]; Cowork in the EU Data Boundary supports GPT models only [S-317]; Claude models outside until they move in [S-238];
    - synced connector content in the tenant's region; Multi-Geo behavior not documented [S-275];
    - custom integration components follow the hosting region rule (link `hosting-architecture.md`);
  - residency commitments link `../05-security-compliance-responsible-ai/compliance-and-privacy.md`; government and sovereign cloud differences as caveats;
  - the readiness checklist for this page's areas (tenant, environment, residency) in the table "Area | Check | Evidence | Owner | Single home"; the network and identity runbooks carry their own checklists, and the overview lists the three in order (SC-002);
  - the edge cases as bullets: an organization relying on the EU Data Boundary expands to several countries; a change can't be scoped to a test audience; users and data in different geographies;
  - generic diagram `D-08-07` (production tenant with test audience and optional test tenant; primary and satellite geographies);
  - deferred: "Tenant-specific Multi-Geo and residency configuration (deepen in an organization-specific annex, outside the North Star)".
- [X] T014 [US2] Create `docs/08-integration-workflows/diagrams/tenant-and-environments.drawio.svg` and embed it as `D-08-08` (depends on T013):
  - **Boundaries**:
    - production tenant: primary geography and a satellite geography, each with People glyphs, Copilot and Cowork shapes, and OneDrive and SharePoint as Document glyphs;
    - the scoped test audience inside production;
    - an optional dedicated test tenant (Building Cloud glyph);
    - Azure: one region per geography with a Container Apps icon.
  - **Numbered steps**:
    1. Personal deployment for development.
    2. Scoped test audience with nonproduction data.
    3. Dedicated test tenant only when justified.
    4. User data stored by Preferred Data Location.
    5. Custom integration components deployed in the same geography.
    6. EU Data Boundary check before Multi-Geo.
- [X] T015 [P] [US2] Create `docs/08-integration-workflows/network-runbook.md` (audience: platform owner, operations and support, security and compliance reviewer). It covers:
  - the network runbook table "Traffic or endpoint | Treatment | Verification | Owner | Source (status)":
    - Microsoft 365 required endpoints by category from the web service [S-313], [S-309];
    - the whole `*.cloud.microsoft` domain and full WebSocket Secure connectivity to `*.office.com`, `*.cloud.microsoft`, and `copilot.cloud.microsoft` [S-160];
    - Copilot app endpoints [S-311];
    - Cowork: `*.gateway.prod.island.powerapps.com:443`, `copilot.cloud.microsoft`, sign-in and Graph; long-lived SSE streams with no timeout or at least 30 minutes; TLS inspection not supported; PowerPlatformInfra service tag for IP-based firewalls [S-312];
    - Microsoft's published egress for calls to MCP servers: the static egress list for declarative agents and federated connectors, with an EU subnet, changing with seven days' notice, not covering agent-to-agent calls [S-333], plus the Cowork ranges [S-312]. Optional allow-listing at the central API gateway; it never replaces authentication;
  - the TLS bypass default verbatim from the authoring rules (North Star default, adjustable, home here), with Microsoft's principles: bypass TLS decryption, interception, deep packet inspection, and content filtering; proxy authentication and blocking WebSockets cause issues [S-308], [S-309], [S-310]. The tenant restrictions decryption exception links `identity-runbook.md`;
  - bandwidth and latency considerations: direct local egress for Microsoft 365 traffic per the principles [S-308];
  - verification steps with owners (WebSocket test, Cowork streaming test, endpoint list refresh from the web service);
  - the network readiness checklist "Area | Check | Evidence | Owner | Single home" (one row per runbook check, linking the runbook rows; SC-002);
  - Cowork browser tasks run on the user's device in Edge and inherit Conditional Access, DLP, and tenant browsing policies [S-006], [S-115] (link the section 05 device and browsing policies);
  - unapproved AI apps (FR-013), table "Control | Product | What it blocks or limits | License | Status":
    - Defender for Cloud Apps Generative AI category with unsanctioning, enforced through Defender for Endpoint Network Protection [S-120], [S-323];
    - Global Secure Access Artificial Intelligence web category [S-324] and Shadow AI discovery [S-325];
    - Edge for Business DLP for unmanaged AI apps [S-233];

    Section 05 stays the home of the shadow AI control requirement (link `../05-security-compliance-responsible-ai/data-protection.md`);
  - the inconsistency note: Optimize, Allow, and Default names (verified 2026-11-20);
  - generic diagram `D-08-09` (traffic classes: Microsoft 365 direct with bypass; general internet inspected; unapproved AI blocked);
  - deferred: "Network readiness KPIs (deepen in 09-measurement-kpis)".
- [X] T016 [US2] Create `docs/08-integration-workflows/diagrams/network-runbook.drawio.svg` and embed it as `D-08-10` (depends on T015):
  - **Boundaries**:
    - user device: Laptop glyph with Edge as a labeled shape;
    - corporate network: proxy and firewall as labeled shapes;
    - Microsoft Entra Global Secure Access (Entra Internet Access icon), optional;
    - Microsoft 365 service boundary: Copilot and Cowork shapes;
    - Microsoft Defender for Cloud Apps as a labeled shape;
    - unapproved AI app: Globe glyph.
  - **Numbered steps**:
    1. Copilot traffic to `*.cloud.microsoft` over WebSocket, bypassing TLS inspection.
    2. Cowork streaming to the Cowork gateway with no proxy timeout.
    3. Endpoint lists refreshed from the web service.
    4. An unapproved AI app is blocked by Network Protection or the Global Secure Access AI category.
    5. Microsoft's static egress reaches the organization's API gateway.
- [X] T017 [P] [US2] Create `docs/08-integration-workflows/identity-runbook.md` (audience: security and compliance reviewer, platform owner). It covers:
  - tenant restrictions for personal and foreign-tenant accounts (the organization's choice; no default):
    - universal tenant restrictions v2 through Global Secure Access (no decryption, all devices and platforms);
    - proxy header injection, which decrypts only the documented sign-in domains (Microsoft's documented exception to the TLS bypass);
    - authentication-plane protection generally available; data-plane and Windows enforcement preview; Entra ID P1 or P2 [S-319];
    - Microsoft advises not to block `copilot.cloud.microsoft` for personal accounts [S-040], [S-160];
  - the reference Conditional Access table "Policy name | Users or groups | Target apps | Conditions | Grant controls | Rollout", with placeholders, implementing the section 05 identity and access controls without redefining them (link `../05-security-compliance-responsible-ai/identity-and-access.md`, `control-baseline.md`) (FR-012):
    - MFA and compliant device for the pilot group, then all users;
    - target the Office 365 app group, which includes Enterprise Copilot Platform and related Copilot resources [S-113], plus the Cowork host app that must be allowed [S-312];
    - administrators;
    - agent identities: block except approved agent identities [S-322], [S-244];
    - report-only first;
  - named locations: IP ranges, countries, or the Global Secure Access compliant network [S-320], [S-321];
  - identities for agents and custom integration components, table "Identity type | Used for | Lifecycle owner | Source (status)":
    - Entra Agent ID with sponsor [S-116];
    - Conditional Access for agents (license; agent risk preview; no effect for API-key agents) [S-322];
    - disabling agent identities in the Entra admin center [S-374];
    - managed identities for Azure-hosted components [S-357];
    - delegated on-behalf-of access [S-359];
  - the identity readiness checklist "Area | Check | Evidence | Owner | Single home" (tenant restrictions option chosen, Conditional Access policies in report-only then enforced, named locations, Cowork host app allowed, agent identity policy; single home section 05 for control requirements; SC-002);
  - "not documented" item: whether the Cowork host app is part of the Office 365 app group (verified 2026-11-20);
  - generic diagram `D-08-11` (sign-in checks: tenant restrictions → Conditional Access → named location → grant);
  - deferred: "Tenant-specific Conditional Access values and named location ranges (deepen in an organization-specific annex, outside the North Star)".
- [X] T018 [US2] Create `docs/08-integration-workflows/diagrams/identity-runbook.drawio.svg` and embed it as `D-08-12` (depends on T017):
  - **Boundaries**:
    - users and agents: Person glyph, Bot glyph;
    - Microsoft Entra ID: Conditional Access, tenant restrictions v2, Agent ID as Entra icons or labeled shapes;
    - Global Secure Access (Entra Global Secure Access icon), optional;
    - Microsoft 365 service boundary: Copilot and Cowork shapes;
    - Azure: Managed Identities icon on a Container Apps icon.
  - **Numbered steps**:
    1. A personal-account sign-in is blocked by tenant restrictions.
    2. The user passes Conditional Access (MFA, compliant device).
    3. The Cowork host app is allowed.
    4. An agent identity is blocked unless approved.
    5. A custom integration component uses a managed identity and on-behalf-of.
- [X] T019 [US2] Register and resolve in `docs/03-licensing-and-cost/purchasing-and-bundles.md`, `docs/02-target-architecture/index.md`, `docs/05-security-compliance-responsible-ai/data-protection.md`, `docs/05-security-compliance-responsible-ai/identity-and-access.md`, and `docs/12-appendix/` (depends on T013–T018):
  - in `docs/02-target-architecture/index.md`, replace the two deferred entries "tenant, environment, and multi-geo topology" and "network and endpoint requirements" with pointers to `../08-integration-workflows/tenant-and-environments.md` and `../08-integration-workflows/network-runbook.md`, keeping its remaining Deferred entry;
  - in `docs/03-licensing-and-cost/purchasing-and-bundles.md`, after the "Microsoft Agent 365 licensing" subsection, add a short subsection "Microsoft 365 Multi-Geo add-on" (analysis decision 2026-11-20; FR-001). Content: add-on license per user hosted in a satellite geography; Enterprise Agreement customers buy at least 5% of eligible users; eligible base plans (for example Microsoft 365 E3, E5, E7; Office 365 E3, E5); small business and education plans don't qualify; Multi-Geo customers are not in scope for the EU Data Boundary [S-318]; a link to `../08-integration-workflows/tenant-and-environments.md` for the North Star default and the EU Data Boundary precedence. Keep the page's length rule (add or update `length-justification` if it now exceeds 900 words), and link this subsection from `tenant-and-environments.md`;
  - in `docs/05-security-compliance-responsible-ai/data-protection.md`, replace "network and proxy blocking of unapproved AI apps" with a pointer to `../08-integration-workflows/network-runbook.md`;
  - in `docs/05-security-compliance-responsible-ai/identity-and-access.md`, replace both entries ("network, proxy, and identity configuration runbooks", "tenant-specific Conditional Access policy set and named locations") with pointers to `network-runbook.md` and `identity-runbook.md`, and add "Deferred: Tenant-specific Conditional Access values and named location ranges (deepen in an organization-specific annex, outside the North Star)";
  - add `D-08-07` to `D-08-12` to the diagram index;
  - add the new source ids cited by the US2 pages (for example S-308 to S-317, S-319 to S-327, S-333, S-357, S-359, S-374), and `Used in` 08 for reused sources (for example S-040, S-105, S-113, S-115, S-116, S-120, S-160, S-232, S-233, S-238, S-244, S-275).
- [X] T020 [US2] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US2 files (keeping broken links to sibling section 08 pages), and run SC-002 from `quickstart.md`

**Checkpoint**: US1 and US2 complete (both P1 stories)

---

## Phase 5: User Story 3 - Design end-to-end workflows with human approval points (Priority: P2)

**Goal**: Business owners, makers, and architects design workflows with AI roles, approval points, failure handling, and audit evidence.

**Independent Test**: For one business process, a reader produces a workflow design from the template (spec US3, SC-003).

- [X] T021 [US3] Create `docs/08-integration-workflows/workflow-design.md` (audience: business owner, enterprise architect, maker/developer). It covers:
  - the method in short steps:
    1. map the process;
    2. assign the AI role per step (assist, act with approval, or none);
    3. pick the pattern (link `integration-patterns.md`);
    4. classify change type;
    5. set approval points;
    6. design hand-offs and failures;
    7. name audit evidence and owner;
  - the workflow design template table "Step | AI role | Pattern | Change type | Approval point | Data hand-off | Failure handling | Audit evidence | Owner" with a short supplier-onboarding example, labeled as an example (FR-014);
  - "AI prepares, the system approves" and the High-tier template threshold, verbatim from the authoring rules (North Star default, adjustable, home here; section 08 is the single home and the section 04 autonomy policy links here);
  - Cowork approvals: the user approves before Cowork sends email, posts, or changes shared systems [S-006], [S-021], [S-119]; federated connector writes need user approval [S-164]; MCP and API plugin confirmation prompts [S-257]; Microsoft's pilot charter and decision scorecard for a Cowork workflow [S-284];
  - the Cowork capabilities table "Capability | Use in a workflow step | Status (date) | Source" (FR-014):
    - delegated multi-step tasks with approvals [S-021], [S-006];
    - built-in skills (Email, Scheduling, Communications) [S-021];
    - custom skills and plugins [S-007] (build rules link `../06-extensibility/extension-types.md`);
    - Cowork connectors to remote MCP servers [S-125];
    - local browser tasks on the user's device (Edge, web only) [S-115];
    - model choice (GPT models only within the EU Data Boundary) [S-317];
    - credits per task (link `../03-licensing-and-cost/credit-budgeting-and-forecasting.md`);
  - failure handling: throttling (HTTP 429 with a suggested wait time [S-332]); the under-30-seconds Cowork tool-call limit [S-125]; retries, fallbacks, and user messages;
  - audit evidence: Purview CopilotInteraction records with the plugin used [S-103], Cowork audit [S-100], and the system of record history;
  - multi-agent hand-offs follow the rule on `integration-patterns.md`;
  - edge cases as bullets: an external system fails mid-workflow; an agent calls another agent or tool chain;
  - links to risk tiers (`../04-governance-operating-model/risk-tiers.md`), the lifecycle, and section 09 for value KPIs;
  - generic diagram `D-08-13` (swimlanes: user, Copilot or Cowork, system of record, approver; a draft created, then approved in the system);
  - deferred: "Workflow value baselines and KPIs (deepen in 09-measurement-kpis)".
- [X] T022 [US3] Create `docs/08-integration-workflows/diagrams/workflow-design.drawio.svg` and embed it as `D-08-14` (depends on T021):
  - **Boundaries**:
    - user: Person glyph;
    - Microsoft 365 service boundary: Cowork shape, approval dialog as a labeled shape;
    - organization's Azure subscription: API Management icon for a custom integration component;
    - system of record: ERP as a Database glyph, approver as a Person glyph, approval queue as Clipboard Task List;
    - Microsoft Purview: labeled shape for audit.
  - **Numbered steps**:
    1. The user delegates the task to Cowork.
    2. Cowork reads data (no approval needed).
    3. The user approves sending a non-consequential update.
    4. Cowork creates a draft record through the custom integration component.
    5. The approver approves in the system of record.
    6. Audit records are written to Purview and the system history.
- [X] T023 [US3] Register and resolve in `docs/04-governance-operating-model/policy-framework.md` and `docs/12-appendix/` (depends on T021, T022):
  - in `docs/04-governance-operating-model/policy-framework.md`, add to the "Autonomy and human approval (Cowork)" row a short pointer link to the "AI prepares, the system approves" rule on `../08-integration-workflows/workflow-design.md`, without restating it (FR-001);
  - add `D-08-13` and `D-08-14` to the diagram index;
  - add any new source ids cited (none expected beyond earlier stories), and `Used in` 08 for reused sources (for example S-007, S-021, S-100, S-103, S-115, S-119, S-284, S-317).
- [X] T024 [US3] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US3 files, and run SC-003 from `quickstart.md`

**Checkpoint**: US3 complete

---

## Phase 6: User Story 4 - Host and operate custom integration components (Priority: P2)

**Goal**: Pro developers and platform owners produce hosting designs and operate integrations with service levels, resilience, and one inventory.

**Independent Test**: For an MCP server that exposes an internal API, a reader produces a hosting design and labels Microsoft requirements and organization's choices (spec US4, SC-004).

- [X] T025 [P] [US4] Create `docs/08-integration-workflows/hosting-architecture.md` (audience: maker/developer, platform owner, enterprise architect). It covers:
  - Microsoft requirements versus the organization's choices: Microsoft requires a public HTTPS endpoint, TLS 1.2+, and a supported transport (Cowork: Streamable HTTP, under 30 seconds per tool call) [S-137], [S-125]; the rest is the organization's choice;
  - the hosting model, vendor-hosted direct connection, on-premises access, hosting region, and logging defaults, verbatim from the authoring rules (North Star default, adjustable, home here);
  - the hosting design table "Area | North Star default or option | Microsoft requirement or organization's choice | Source" covering:
    - hosting options and trade-offs: Container Apps or App Service for custom servers; Functions for lightweight tools, with Premium to avoid cold starts; Functions MCP extension with Streamable HTTP; App Service built-in MCP preview [S-355], [S-352], [S-353], [S-354];
    - automation workflows (for example ITSM automations on Azure Logic Apps or Power Automate, the organization's choice): the same hosting model, region, metadata-only logging, managed identity, and integration record rules; service levels per the automation identities default on `itsm-integration.md`;
    - custom-engine agents: Agents SDK with Azure Bot Service, or Foundry publishing [S-343], [S-344]. Where the channel lets the organization set the endpoint, the central API gateway fronts the messaging endpoint (Azure Bot Service calls the gateway, which forwards to the agent); Foundry-published agents use Foundry's managed channel; in both cases tool calls go through the gateway. The Agent 365 SDK covers identity and observability, not hosting [S-345]. Model access options are named with status only, with model selection in section 11;
    - the central API gateway: API Management exposes a REST API as an MCP server or governs an existing MCP server (MCP 2025-06-18 or later); supported tiers; inbound Entra token validation; outbound credential manager; policies per MCP server [S-348], [S-349], [S-350], [S-351];
    - authentication: delegated on-behalf-of for user access [S-359]; managed identities [S-357]; Entra ID doesn't support Dynamic Client Registration, so clients need a preconfigured client ID [S-356]; plugin authentication options [S-138];
    - secrets: Key Vault with managed identity [S-358];
    - private networking: private endpoints [S-360]; API Management virtual network options [S-361]. Optional defense in depth: allow-list the static egress list for declarative agents and federated connectors [S-333] plus the Cowork ranges [S-312] at the gateway, exclude agent-to-agent callers (not covered by the static list), and refresh on Microsoft's seven-day change notice. Entra token validation stays mandatory because IP allow-listing doesn't replace authentication;
    - resilience and scaling: link the defaults on `integration-operations.md`; zone support by tier (API Management Premium classic zones and multi-region, Premium v2 and Standard v2 zones only; Container Apps zone redundancy set at creation with a virtual network; Functions Flex Consumption and Premium) [S-364], [S-365], [S-366]; geography as a residency boundary, and region pairs give no automatic failover [S-367], [S-368];
    - monitoring and logging: API Management MCP telemetry to Application Insights without tool arguments and results unless payload logging is enabled, which supports the metadata-only default [S-369];
    - environments: link `tenant-and-environments.md` and the section 06 release pipeline;
    - cost options as the organization's choice (tags [S-370]; link `../03-licensing-and-cost/usage-tracking-and-showback.md`);
  - edge cases as bullets: a component serving several geographies; troubleshooting that needs request content;
  - "not documented" items: general availability wording for API Management MCP (no preview label; verified 2026-11-20);
  - generic diagram `D-08-15` (layers: client hosts → central API gateway → compute → secrets and identity → back ends, on-premises over private connectivity);
  - deferred: "Model selection and evaluation criteria for custom-engine agents (deepen in 11-continuous-evaluation)".
- [X] T026 [US4] Create `docs/08-integration-workflows/diagrams/hosting-architecture.drawio.svg` and embed it as `D-08-16` (depends on T025):
  - **Boundaries**:
    - Microsoft 365 service boundary: Copilot and Cowork shapes; Microsoft Entra ID icon;
    - the organization's Azure subscription, region A: API Management, Container Apps Environments, Function Apps, Key Vaults, Managed Identities, Private Endpoints, Application Insights, Log Analytics Workspaces icons;
    - region B in the same geography: API Management and Container Apps icons, dashed, for High-tier and business-critical components;
    - on-premises: Virtual Network Gateways or ExpressRoute Circuits icon, line-of-business system as a Database glyph;
    - vendor services: a vendor-hosted MCP server, connected directly;
    - Azure Bot Service (Bot Services icon) in front of the gateway for a custom-engine agent hosted on Container Apps.
  - **Numbered steps**:
    1. Copilot calls the gateway with an Entra token; for a custom-engine agent, Azure Bot Service calls the gateway, which forwards to the agent.
    2. The gateway validates the token and applies policies.
    3. Compute uses on-behalf-of and Key Vault through a managed identity.
    4. A private endpoint reaches the back end; on-premises is reached over VPN or ExpressRoute.
    5. Metadata is logged to Application Insights.
    6. Failover to the second region.
    7. A vendor-hosted MCP server is called directly.
- [X] T027 [P] [US4] Create `docs/08-integration-workflows/integration-operations.md` (audience: platform owner, operations and support, business owner). It covers:
  - the one-inventory rule (North Star default, adjustable, home here; section 08 is the single home and the section 06 catalog page links here). Table "Field | Content | Source (registry or governance record)" for the integration record, whose type is Microsoft-built connector, vendor-hosted MCP server or vendor connector, custom integration component (including automation workflows), or reverse-direction consumer. Fields: type, owner, risk tier, business-critical classification, service level, hosting model, recertification date, Agent 365 registry link, vendor review (date and outcome; vendor-hosted MCP servers, vendor connectors, non-Microsoft reverse-direction consumers), consented API permissions (reverse-direction consumers, granted only after the record exists, and app-only automation identities), and billing link (section 03). It reuses the section 04 lifecycle stages (Requested, Approved, Published, Monitored, Recertified, Retired or blocked) and tier cadences (link `../04-governance-operating-model/agent-and-extension-lifecycle.md`) and the section 06 governance record (link `../06-extensibility/publishing-and-catalog.md`);
  - the service levels and resilience table "Tier | Availability | Recovery | Monitoring | Resilience" and the business-critical classification, verbatim from the authoring rules (North Star default, adjustable, home here); no response-time target;
  - the operating signals table "Signal | Source (status) | Owner | Threshold or trigger | Action": gateway availability and error rate; HTTP 429 rates; registry status; audit events; credit consumption (link section 03); unexpected growth in metered integration consumption (Copilot Credits, pay-as-you-go, metered APIs) routed to the cost owner; change and recertification triggers (link `../06-extensibility/testing-and-operations.md`);
  - edge case bullet: integration consumption costs grow unexpectedly. Follow the section 03 budgets and alerts (link `../03-licensing-and-cost/credit-budgeting-and-forecasting.md` and `../03-licensing-and-cost/spending-policy-patterns.md`) without restating them;
  - how Microsoft Agent 365 supports integrations (FR-018):
    - registry of agents and tools, including MCP servers [S-255];
    - tool controls (per-tool control rolling out) [S-084];
    - agent identities [S-116];
    - activity visibility: observability needs E7 or Agent 365 [S-081]; Activity metrics don't list Cowork [S-382];
    - Agent 365 generally available [S-024];
  - how Microsoft Purview supports integrations (FR-018):
    - CopilotInteraction audit with the plugin used and accessed resources [S-103];
    - admin agent events [S-381];
    - DLP for prompts, labeled content, and web search; DLP for plugin, MCP, or connector content not documented [S-101];
    - DSPM AI inventory with Agent 365 [S-112];
    - MCP-specific audit fields not documented (verified 2026-11-20);

    Configuration stays in sections 04 to 06 (links);
  - generic diagram `D-08-17` (operate loop: record → monitor → alert owner → recover → recertify or retire);
  - deferred: "Integration service-level dashboards (deepen in 09-measurement-kpis)".
- [X] T028 [US4] Create `docs/08-integration-workflows/diagrams/integration-operations.drawio.svg` and embed it as `D-08-18` (depends on T027):
  - **Boundaries**:
    - Microsoft 365 admin center: the Agent 365 icon for the agent and tools registries, with the integration record as a Clipboard Task List glyph;
    - Microsoft Purview: labeled shape for audit and DLP;
    - Azure: Monitor, Application Insights, API Management icons;
    - ITSM tool: labeled shape;
    - owners: People glyph.
  - **Numbered steps**:
    1. Create the integration record and registry link.
    2. Gateway and Application Insights signals.
    3. Alert to the owner through the ITSM tool.
    4. Purview audit evidence.
    5. Recertification by tier cadence.
    6. Block or retire through the registry.
- [X] T029 [US4] Register and resolve in `docs/06-extensibility/` (four pages) and `docs/12-appendix/` (depends on T025–T028):
  - in `docs/06-extensibility/connectors-and-actions.md`, replace "Azure hosting architecture for custom-engine agents and MCP servers" with a pointer to `../08-integration-workflows/hosting-architecture.md`, and add "Deferred: Vendor-specific connector configurations (deepen in an organization-specific annex, outside the North Star)" if no Deferred entry remains;
  - in `docs/06-extensibility/extension-types.md`, replace "Azure hosting architecture, model selection, and runtime operations for custom-engine agents and MCP servers" with a pointer to `hosting-architecture.md` and `integration-operations.md` (hosting and runtime operations), plus "Deferred: Model selection and evaluation criteria for custom-engine agents (deepen in 11-continuous-evaluation)";
  - in `docs/06-extensibility/index.md`, replace "Azure hosting architecture for custom-engine agents and MCP servers" with a pointer to `hosting-architecture.md`;
  - in `docs/06-extensibility/publishing-and-catalog.md`, after the "North Star default, adjustable: for extensions published to the organization…" paragraph, add one sentence linking the integration inventory rule on `../08-integration-workflows/integration-operations.md` (connectors and custom integration components also get integration records), without restating it (FR-001, DR-089);
  - add `D-08-15` to `D-08-18` to the diagram index;
  - add the new source ids cited (for example S-345, S-348 to S-370, S-381, S-382) and `Used in` 08 for reused sources (for example S-024, S-081, S-084, S-101, S-112, S-138, S-255).
- [X] T030 [US4] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US4 files, and run SC-004 from `quickstart.md`

**Checkpoint**: US4 complete

---

## Phase 7: User Story 5 - Integrate Copilot operations with IT service management (Priority: P2)

**Goal**: Operations, support, the program lead, and the platform owner run Copilot and Cowork operations through the ITSM tool.

**Independent Test**: For three operational events, a reader names the ITSM flow, owner, and destination (spec US5, SC-005).

- [X] T031 [US5] Create `docs/08-integration-workflows/itsm-integration.md` (audience: operations and support, platform owner, program lead, cost owner). It covers:
  - the ITSM flows table "Event | Category | Routing | Owner | Destination section | Automation level":
    - user issues by category, consistent with the section 07 support tiers (link `../07-adoption-change/support-and-feedback.md`);
    - approval and exception requests following section 04 decision rights (link `../04-governance-operating-model/approvals-and-exceptions.md`);
    - Message center posts;
    - Cowork access requests;
    - Microsoft 365 Copilot (Premium) license requests (group-based licensing; link `../03-licensing-and-cost/license-lifecycle.md`);
    - credit requests;
    - incidents (link `../05-security-compliance-responsible-ai/incident-response.md`);
  - Message center intake, access, license, and credit requests, and containment defaults, verbatim from the authoring rules (North Star default, adjustable, home here), with the facts:
    - Graph `serviceAnnouncement/messages` v1.0 with `ServiceMessage.Read.All`, delegated or application [S-371];
    - properties: services, category, severity, tags, actionRequiredByDateTime; throttling [S-372];
    - Planner sync as the built-in alternative [S-373];
    - no connector reads message content [S-222];
    - Cowork access only through a spending policy that selects Cowork, scoped by security groups [S-006], [S-045], [S-063];
    - Graph group membership v1.0 [S-379];
    - custom request policies redirect credit requests to an external URL and show "Handled externally"; the result isn't returned [S-065];
    - the beta Cost Management API is delegated only [S-380];
  - the containment playbook table "Step | Action | Product (status) | Automation (Critical or other) | Owner":
    - admin center block, uninstall, and delete for agents and plugins [S-086], [S-084]; MCP server block disables all its tools [S-084]; Cowork plugin block for new conversations [S-126];
    - agent identity disable [S-374], [S-375];
    - session revocation [S-376];
    - removal from the Cowork spending policy group [S-379];
    - Sentinel or Logic Apps orchestration [S-377];
    - package block (beta, delegated only, Agent 365 license) [S-378];
    - Defender real-time protection doesn't list Cowork [S-227];
  - the automation identities default verbatim from the authoring rules (North Star default, adjustable, home here), with the table "Automation | Identity | Permissions and scope | Tier | Service level | Owner" (containment High with a second region; request and intake automations Medium):
    - Message center intake: managed identity, `ServiceMessage.Read.All` (read-only) [S-371];
    - access and license requests: managed identity, a group role scoped to the administrative unit with the spending policy and licensing groups [S-384], [S-379];
    - credit routing: no Graph write; the cost owner assigns credits in the admin center [S-065];
    - containment: a separate managed identity, alerted on use, with `User.RevokeSessions.All` [S-376], the same administrative-unit scope for group removal, and the beta `AgentIdentity.EnableDisable.All` [S-375]; package block runs under the incident owner's delegated sign-in [S-378].

    Each automation has an integration record (link `integration-operations.md`);
  - Power Automate approvals [S-383] and Azure Logic Apps as optional examples (the organization's choice); Copilot Studio and its agent flows out of scope;
  - "not documented" items: an admin notification for new credit requests; a connector that reads Message center content (verified 2026-11-20);
  - generic diagram `D-08-19` (events → ITSM tool → routing → destination sections);
  - deferred: "Message center evaluation criteria and targets (deepen in 11-continuous-evaluation)" and "Vendor-specific ITSM configurations (deepen in an organization-specific annex, outside the North Star)".
- [X] T032 [US5] Create `docs/08-integration-workflows/diagrams/itsm-integration.drawio.svg` and embed it as `D-08-20` (depends on T031):
  - **Boundaries**:
    - Microsoft 365: Message center, admin center Cost Management, Copilot and Cowork as labeled shapes; Agent 365 icon;
    - Microsoft Graph: labeled shape;
    - automation: Logic Apps and Power Automate icons (the organization's choice), each with a Managed Identities icon;
    - ITSM tool: labeled shape with Headset and Clipboard Task List glyphs;
    - Microsoft Entra ID: icon;
    - Microsoft Sentinel: icon;
    - Microsoft Purview: labeled shape.
  - **Numbered steps**:
    1. Daily pull of Message center posts into the ITSM tool.
    2. Platform owner triage to section 11.
    3. Access or license request approved and user added to the spending policy group or the group-based licensing group.
    4. Credit request redirected to the ITSM tool and approved by the cost owner.
    5. A Critical detection triggers the playbook.
    6. Sessions revoked and the user removed from the Cowork group; agent identity disabled (beta).
    7. The incident owner blocks the agent or MCP server in the admin center or through the beta API.
- [X] T033 [US5] Register and resolve in `docs/04-governance-operating-model/approvals-and-exceptions.md`, `docs/05-security-compliance-responsible-ai/incident-response.md`, `docs/07-adoption-change/support-and-feedback.md`, `docs/11-continuous-evaluation/index.md`, and `docs/12-appendix/` (depends on T031, T032):
  - in `docs/04-governance-operating-model/approvals-and-exceptions.md`, replace "approval and exception workflow automation in the service desk" with a pointer to `../08-integration-workflows/itsm-integration.md`;
  - in `docs/05-security-compliance-responsible-ai/incident-response.md`, replace "automated containment playbooks" with a pointer to `itsm-integration.md`;
  - in `docs/07-adoption-change/support-and-feedback.md`, replace "Ticket categories and service desk tool integration" with a pointer to `itsm-integration.md`;
  - in `docs/11-continuous-evaluation/index.md`, replace "automation of Message center intake with a ticketing tool" with a pointer to `itsm-integration.md` (section 11 stays a placeholder);
  - keep at least one Deferred entry per page;
  - add `D-08-19` and `D-08-20` to the diagram index;
  - add the new source ids cited (for example S-371 to S-380, S-383, S-384) and `Used in` 08 for reused sources (for example S-045, S-063, S-065, S-086, S-126, S-222, S-227).
- [X] T034 [US5] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US5 files, and run SC-005 from `quickstart.md`

**Checkpoint**: US5 complete

---

## Phase 8: User Story 6 - Apply worked examples across industries (Priority: P3)

**Goal**: Program leads, business owners, and architects see the North Star applied end to end in four cross-industry examples.

**Independent Test**: Given an industry and a persona, a reader finds the closest example and lists its pattern, controls, and KPIs (spec US6, SC-006).

- [X] T035 [US6] Create `docs/08-integration-workflows/worked-examples.md` (audience: program lead, business owner, enterprise architect), with `length-justification` (four examples). Each example has a worked-example table "Element | Decision | Single home" with rows: persona and entitlement, workflow, pattern and connection option, extension type and tier, controls, adoption wave, KPIs, adaptation note. The examples (FR-019):
  - manufacturing field service: facilities technician on Copilot Chat (section 03 entitlement); an approved agent grounded on a synced connector to the maintenance system through the Microsoft Graph connector agent; billed under the section 03 pay-as-you-go policy for Copilot Chat agents (pay-as-you-go tenants get connector grounding in agents only [S-330]); read-only; Medium tier (internal data);
  - financial services compliance evidence: compliance officer, Cowork; a federated connector to the evidence repository with Purview audit; drafts only; High tier with the workflow design template;
  - public sector or construction bid management: bid manager, Cowork; a vendor-hosted MCP server for the tender portal after vendor review; submissions created as drafts; High tier (write-capable vendor MCP server, section 04), so the workflow design template is mandatory;
  - professional services customer briefing: sales account manager; CRM through a Microsoft-built connector (primary path); Medium tier for the read-only path, High where CRM content is labeled confidential (section 04). Variant: the CRM's own assistant calls the Work IQ API. It is a non-Microsoft AI tool, so state the rule: section 06 vendor review, at least Medium tier (section 04), delegated identity, Work IQ API billed in Copilot Credits (section 03).

  Personas link `../07-adoption-change/personas-and-scenarios.md`; entitlements `../03-licensing-and-cost/entitlements-and-license-planning.md`; tiers `../04-governance-operating-model/risk-tiers.md`; controls section 05; extension types section 06; waves `../07-adoption-change/adoption-strategy.md`; KPIs section 09 ids.

  Also:
  - an adaptation paragraph explaining how to adapt the closest example to another industry; full industry catalogs stay organization-specific;
  - generic diagram `D-08-21` (example anatomy: persona → workflow → pattern → extension → controls → wave → KPIs);
  - deferred: "Full industry scenario and persona catalogs (deepen in an organization-specific annex, outside the North Star)" and "Integration rollout sequencing per industry (deepen in 10-roadmap-maturity)".
- [X] T036 [US6] Create `docs/08-integration-workflows/diagrams/example-field-service.drawio.svg` (`D-08-22`) and `docs/08-integration-workflows/diagrams/example-compliance-evidence.drawio.svg` (`D-08-23`) and embed them in `worked-examples.md` with Steps lists (depends on T035):
  - `D-08-22`:
    - **Boundaries**: technician (Person and Phone glyphs); Microsoft 365 service boundary with Copilot Chat, the approved agent, and the Microsoft Graph index; Azure subscription with the pay-as-you-go billing policy (Cost Management icon); on-premises maintenance system (Database glyph) with the Microsoft Graph connector agent (Desktop Tower glyph).
    - **Steps**: connector agent indexes work orders with ACLs; technician asks the approved agent in Copilot Chat; answer trimmed to permissions; usage billed pay-as-you-go; KPIs reported.
  - `D-08-23`:
    - **Boundaries**: compliance officer; Microsoft 365 service boundary with Cowork, a federated connector, and Purview (labeled shapes); evidence repository; approver.
    - **Steps**: Cowork gathers evidence live; drafts the evidence pack; the user approves sharing; the approver signs off in the repository; Purview audit.
- [X] T037 [US6] Create `docs/08-integration-workflows/diagrams/example-bid-management.drawio.svg` (`D-08-24`) and `docs/08-integration-workflows/diagrams/example-customer-briefing.drawio.svg` (`D-08-25`) and embed them in `worked-examples.md` with Steps lists (depends on T035):
  - `D-08-24`:
    - **Boundaries**: bid manager; Cowork; the vendor tender portal MCP server (vendor services boundary); SharePoint as a Document glyph; Agent 365 icon for the tools registry.
    - **Steps**: MCP server approved and registered; Cowork collects tender documents; drafts the bid pack in SharePoint; the user approves; the submission is created as a draft in the portal.
  - `D-08-25`:
    - **Boundaries**: sales account manager; Copilot; the CRM with a Microsoft-built connector, or the CRM-hosted assistant calling the Work IQ API (Apps glyph); Microsoft Graph.
    - **Steps**: connector grounds the CRM account; Copilot drafts the briefing from mail, meetings, and CRM; the alternative path is the CRM assistant calling the Work IQ API with delegated identity.
- [X] T038 [US6] Register and resolve in `docs/03-licensing-and-cost/entitlements-and-license-planning.md`, `docs/06-extensibility/`, `docs/07-adoption-change/`, and `docs/12-appendix/` (depends on T035–T037):
  - in `docs/03-licensing-and-cost/entitlements-and-license-planning.md`, replace "industry-specific persona catalogs (deepen in 08-integration-workflows)" with a pointer to `../08-integration-workflows/worked-examples.md`, and add "Deferred: Full industry persona catalogs (deepen in an organization-specific annex, outside the North Star)";
  - in `docs/06-extensibility/index.md`, `maker-enablement.md`, `publishing-and-catalog.md`, and `release-pipeline.md`, replace "Worked examples per persona and industry" with a pointer to `worked-examples.md`; in `maker-enablement.md` add "Deferred: Industry-specific maker scenario catalogs (deepen in an organization-specific annex, outside the North Star)" because no Deferred entry remains;
  - in `docs/07-adoption-change/adoption-strategy.md`, `champions-and-community.md`, `communication-templates.md`, `index.md`, `personas-and-scenarios.md`, and `training-curriculum.md`, replace the industry-specific entries with pointers to `worked-examples.md` (resolved at worked-example level; full catalogs stay organization-specific);
  - add `D-08-21` to `D-08-25` to the diagram index;
  - add any new source ids cited and `Used in` 08 for reused sources.
- [X] T039 [US6] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US6 files, and run SC-006 from `quickstart.md`

**Checkpoint**: All user stories complete

---

## Phase 9: Section Overview and Cross-Cutting Updates

**Purpose**: Rewrite the overview, replace the old diagrams, and update shared files

- [X] T040 Rewrite `docs/08-integration-workflows/index.md` completely as the section overview per `contracts/integration-page.md` (audience: enterprise architect, platform owner, maker/developer, security and compliance reviewer, operations and support). It contains:
  - a summary and scope statement (Copilot Studio out of scope; commercial cloud);
  - the integration architecture at a glance: patterns, platform foundations, workflows, hosting, operations, ITSM;
  - the North Star integration principles as one list, each linking its home page: reuse before build; live over copy for sensitive data; delegated identity by default; "AI prepares, the system approves"; one inventory; shared hosting platform with the central API gateway;
  - a reading path table "Question | Page" linking all ten pages with the question each answers, covering the five SC-009 questions, and listing the three readiness checklists in order (tenant and environments, network runbook, identity runbook) for SC-002;
  - the integration evidence table "Stage | Evidence (section 10 clause) | How to produce it (section 08 page) | Owner", one row per stage with the T042 clauses, linking `../10-roadmap-maturity/index.md` (FR-021, SC-011);
  - key recommendations;
  - known limitations: preview, beta, and inconsistent items with dates, plus government and sovereign cloud caveats;
  - generic diagram `D-08-01` (integration architecture at a glance), replacing the old pattern diagram.

  Remove content now homed on subpages: the old pattern table, readiness considerations, and old recommendations. Replace the deferred entries "Per-system integration reference designs and connector selection catalog" and "Network, proxy, and identity configuration runbooks" by the new pages, and add "Deferred: Integration KPI dashboards (deepen in 09-measurement-kpis)" and "Deferred: Integration rollout sequencing (deepen in 10-roadmap-maturity)" (FR-002).
- [X] T041 Create a new reference-style `docs/08-integration-workflows/diagrams/integration-architecture.drawio.svg` embedded in `index.md` as `D-08-02`, and delete `docs/08-integration-workflows/diagrams/integration-landscape.drawio.svg` (depends on T040):
  - **Boundaries**:
    - users and devices;
    - Microsoft 365 service boundary: Copilot, Copilot Chat, Cowork, Microsoft Graph and Work IQ, Agent 365 registry, Purview;
    - Microsoft Entra ID;
    - the organization's Azure subscription: central API gateway, shared hosting platform;
    - vendor services;
    - on-premises;
    - ITSM tool.
  - **Numbered steps**:
    1. Ground in Graph and Work IQ.
    2. Connectors.
    3. Remote MCP servers (vendor direct; custom behind the gateway).
    4. Delegated work in Cowork with approvals.
    5. Inventory and audit.
    6. Operations through ITSM.
- [X] T042 Update `docs/09-measurement-kpis/index.md` and `docs/10-roadmap-maturity/index.md`:
  - in `docs/09-measurement-kpis/index.md` (placeholder section; minimal edits), extend `REL-L` ("custom integration components with monitoring, a runbook, and a recovery test"), `REL-O` ("custom integration component availability against the recorded service level; integration error rate"), and `COS-O` ("metered integration consumption per completed task"), with their data sources (gateway metrics and Application Insights [S-369]; integration records), without new KPI ids or rows (FR-020);
  - in the stage table of `docs/10-roadmap-maturity/index.md` (no new column), append "Integration evidence: …" to each stage's Exit criteria (FR-021, SC-011):
    - Foundation: network and identity runbooks verified; integration inventory started;
    - Controlled pilot: pilot integrations recorded with owner, tier, and reference design;
    - Production: tier service levels monitored, recovery tested, inventory complete;
    - Scale: shared hosting platform and reference designs reused across units;
    - Agentic enterprise: High-tier workflow designs current; containment playbooks tested;
  - keep both pages' existing `length-justification` accurate; the evidence table on the section 08 overview (T040) explains how to produce each item.
- [X] T043 Update `docs/contributing.md` (depends on T040):
  - topic lookup: replace "Connectors and grounding patterns" with rows for each new section 08 page (for example "Choose an integration pattern" → `integration-patterns.md`, "Reference designs per system category" → `reference-designs.md`, "Multi-Geo, residency, test environments" → `tenant-and-environments.md`, "Multi-Geo add-on licensing" → `03-licensing-and-cost/purchasing-and-bundles.md`, "Proxy, endpoints, blocking AI apps" → `network-runbook.md`, "Tenant restrictions and Conditional Access reference" → `identity-runbook.md`, "Workflow design and approvals" → `workflow-design.md`, "Hosting MCP servers and custom-engine agents" → `hosting-architecture.md`, "Integration inventory and service levels" → `integration-operations.md`, "Service desk, Message center, containment" → `itsm-integration.md`, "Worked examples" → `worked-examples.md`);
  - follow-up topics: remove the resolved rows pointing to `08-integration-workflows` (02 topology and network; 03 industry persona catalogs; 04 approval automation; 05 Conditional Access, blocking, containment; 06 worked examples; 06 Azure hosting; 07 industry items; 07 ticket integration; 08 reference designs; 08 runbooks; 11 Message center intake);
  - add rows for the new deferred topics: 06 model selection → `11-continuous-evaluation`; the section 08 pages' topics targeting sections 09, 10, and 11; organization-specific annex topics with the target "organization-specific annex (outside the North Star)";
  - update the section 08 row purpose and status in `docs/README.md`.
- [X] T044 Update the appendix registers in `docs/12-appendix/` (depends on T040, T041):
  - `docs/12-appendix/diagram-index.md`: replace the old rows D-08-01 "Integration patterns" and D-08-02 "Integration landscape in Microsoft 365" with the new D-08-01 and D-08-02 titles and source paths, and keep D-08-03 to D-08-25 from the story tasks;
  - `docs/12-appendix/traceability.md`, products and sections only (requirement ids stay from feature 001):
    - Data and action plane: Copilot connectors (synced, federated), remote MCP servers, Work IQ API, Copilot Retrieval API, custom integration components on Azure;
    - Control plane: tenant restrictions v2, Conditional Access reference, Global Secure Access, Defender for Cloud Apps, central API gateway;
    - Observability: API Management and Application Insights telemetry, integration records, Message center API, Sentinel playbooks;
  - `docs/12-appendix/revalidation-checklist.md`, new "Integration items" heading:
    - Work IQ API and MCP `retrieve` status;
    - Copilot Retrieval API pay-as-you-go preview;
    - federated connector status and processing location;
    - synced connector quotas and Multi-Geo behavior;
    - Cowork network endpoints and streaming timeouts;
    - Multi-Geo and EU Data Boundary scope;
    - tenant restrictions v2 data-plane preview;
    - Conditional Access for agents licensing;
    - API Management MCP status and tiers;
    - Functions self-hosted MCP and App Service built-in MCP previews;
    - beta Graph APIs (agent identity, package block, cost management);
    - Message center Planner connector preview;
    - Copilot Managed Runtime status (register shows preview; Learn shows none);
    - administrative-unit-scoped role assignments for service principals and managed identities.
- [X] T045 Search all of `docs/` for statements that conflict with the new integration content and fix them:
  - references to `integration-landscape.drawio.svg` or the old D-08-01 and D-08-02 titles;
  - statements that federated connectors are read-only or in preview;
  - "Retrieval API (preview)" without qualification;
  - multi-agent hand-offs described as preview-only;
  - TLS inspection advice that conflicts with the network runbook;
  - the synonyms "custom component", "organization-hosted component", or "organization-built component";
  - integration statements in `docs/01-vision-and-scope/index.md`, `docs/02-target-architecture/index.md`, `docs/06-extensibility/*.md`, and `docs/07-adoption-change/*.md`.

  Record any substantive correction in `docs/12-appendix/decision-log.md` (Constitution III). Corrections outside section 08 stay minimal and factual, without restructuring (FR-001).

---

## Phase 10: Polish & Validation

- [X] T046 Run `pwsh -File tools/validate-docs.ps1` across all docs and fix remaining failures and warnings; every link between section 08 pages now resolves. Then:
  - confirm that pages above 900 words appear only as accepted NOTEs with a justification;
  - confirm that `git ls-files docs/assets` prints nothing;
  - confirm that only cited ids from S-308 to S-384 are registered;
  - read each section 08 page and confirm that every product or licensing statement carries an `[S-nnn]` citation, every preview, beta, conflicting, or changing item has a status and date, each North Star default is labeled on exactly one home page, and the organization's choices are labeled (SC-007, SC-008).
- [X] T047 Render all section 08 Mermaid diagrams with Mermaid and all section 08 `.drawio.svg` files, and check that:
  - numbered markers match each Steps list and labels do not overlap;
  - diagrams read in grayscale;
  - legends list only the icons and gaps shown;
  - only official icons are used (no Copilot Studio icon, no unofficial logos);
  - trust boundaries are shown on the hosting, network, and identity diagrams.
- [X] T048 Spot-check five integration claims in `docs/08-integration-workflows/` against Microsoft Learn and record claim, source id, and outcome for the PR description (SC-007):
  - Cowork network endpoints and streaming timeout;
  - Multi-Geo and EU Data Boundary scope;
  - Work IQ API general availability and delegated-only access;
  - synced connector access permissions can't be changed after creation;
  - the Package Management API is beta and delegated only.
- [X] T049 Run the reader tests in `specs/007-integration-workflows/quickstart.md` (SC-001 to SC-006, SC-009) and the cross-section checks (SC-010, SC-011), and record the results for the PR description
- [X] T050 Commit `docs/` and `specs/007-integration-workflows/` with Conventional Commit messages, push the branch, and open a pull request titled `docs(integration): add integration and workflows guidance`. Include the constitution compliance check, spot-check results, and reader test results, using `--body-file`.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: none
- **Foundational (Phase 2)**: depends on Setup; blocks all stories (glossary, first sources, decisions). New sources are added per story by the register tasks.
- **User Stories (Phases 3–8)**: depend on Foundational. Pages are separate files and can be written in parallel, but shared files are edited one task at a time: `docs/12-appendix/*`, and the pages of sections 02 to 07, 09, 10, and 11.
- **Overview and cross-cutting (Phase 9)**: depends on all story pages existing (the reading path links them)
- **Polish (Phase 10)**: depends on all previous phases

### User Story Dependencies

- **US1, US2 (P1)**: independent after Foundational. Their pages link later sibling pages (for example `workflow-design.md`, `hosting-architecture.md`), which stay unresolved until those stories run (Links rule).
- **US3 (P2)**: independent; links `integration-patterns.md` (US1).
- **US4 (P2)**: independent; `hosting-architecture.md` and `integration-operations.md` link each other and `tenant-and-environments.md` (US2).
- **US5 (P2)**: independent; links section 04, 05, 07, and 11 pages.
- **US6 (P3)**: depends on the patterns (US1), workflow (US3), and hosting (US4) pages for its links; can be drafted in parallel and validated last.

## Parallel Example: After Phase 2

```text
Task: "Create docs/08-integration-workflows/integration-patterns.md ..."
Task: "Create docs/08-integration-workflows/reference-designs.md ..."
Task: "Create docs/08-integration-workflows/tenant-and-environments.md ..."
Task: "Create docs/08-integration-workflows/network-runbook.md ..."
Task: "Create docs/08-integration-workflows/identity-runbook.md ..."
Task: "Create docs/08-integration-workflows/hosting-architecture.md ..."
Task: "Create docs/08-integration-workflows/integration-operations.md ..."
```

`workflow-design.md` (T021), `itsm-integration.md` (T031), and `worked-examples.md` (T035) can also start in parallel. They are not marked `[P]` only because each is the single page of its story. Each diagram task follows its page task, and register tasks run one at a time.

## Implementation Strategy

### MVP (User Story 1)

1. Phases 1 and 2
2. Phase 3 (integration patterns and reference designs)
3. Validate and review (links to later sibling pages stay unresolved until those stories run)

### Incremental Delivery

1. US1 → US2 (P1: patterns and reference designs; tenant, network, and identity foundations)
2. US3 → US4 → US5 (workflow design; hosting and operations; ITSM)
3. US6 (worked examples)
4. Overview rewrite, cross-section updates, consistency sweep, and polish, then PR

### Notes

- Never commit icon sets, customer data, tenant identifiers, or secrets
- Commit after each phase with `type(scope): description`

---

## Phase 11: Convergence

- [X] T051 Add a documented Microsoft Purview containment action to the containment playbook in `docs/08-integration-workflows/itsm-integration.md`. Verify it on Microsoft Learn first, for example a DLP policy for the Microsoft 365 Copilot and Cowork location or Adaptive Protection for elevated-risk users. Add it as a table row with product, status, automation level, and owner. Update the D-08-20 Steps and description if the diagram changes, link section 05 incident response, and register any new source per FR-017 and US5/AC3 (partial)
- [X] T052 Add glossary entries to `docs/12-appendix/glossary.md` for the North Star terms used across section 08 without a definition: connection option, scoped test audience, containment identity, and workflow design template, each pointing to its home page, per FR-022 and the constitution's naming rule (partial)
- [X] T053 Update the `length-justification` lines of `docs/09-measurement-kpis/index.md` and `docs/10-roadmap-maturity/index.md` to include the integration measures and the integration evidence clauses, per T042 (partial)
- [X] T054 Add a Deferred entry for model selection and evaluation criteria for custom-engine agents (deepen in 11-continuous-evaluation) to `docs/11-continuous-evaluation/index.md`, per the plan's section 11 touch-point (partial)
- [X] T055 Verify the Azure Functions self-hosted MCP server preview on Microsoft Learn. Register a source if needed. Then add the item to the "Integration items" list in `docs/12-appendix/revalidation-checklist.md`, per T044 (partial)
