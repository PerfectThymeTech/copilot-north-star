# Data Model: Integration and Workflows

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md)

The entities are documentation content structures, realized as tables and lists in the section 08 pages. Table formats are in [contracts/integration-artifacts.md](./contracts/integration-artifacts.md). Every default value is labeled "North Star default, adjustable" on exactly one home page; Microsoft requirements are labeled with their source and status, and Azure or other hosting choices are labeled "the organization's choice".

## Integration pattern

| Field | Rule |
|---|---|
| name | One of the ten catalog patterns (FR-007): in-app; grounding through Microsoft Graph and Work IQ; synced connector; federated connector; remote MCP server (plugin or Cowork connector); agent or plugin action; Cowork delegated multi-step work; custom-engine agent; Microsoft 365 grounding in other apps (reverse direction); multi-agent hand-off |
| use when | One sentence |
| data location | Stays in source, indexed in Microsoft Graph, or leaves the Microsoft 365 service boundary |
| identity model | Delegated user (default) or app-only (flagged as higher risk; section 04 tier review) |
| host support | Microsoft 365 Copilot, Copilot Chat, Cowork, agents; with status and verification date |
| licensing and cost | Link to section 03 (license, Copilot Credits, pay-as-you-go, metered APIs) |
| extension type | Link to the section 06 extension type |
| trade-offs | One or two short phrases |
| status | Generally available, preview, or rolling out; multi-agent hand-offs are allowed in production where Microsoft documents them (normal section 04 tiers); undocumented or preview hand-offs go to section 11 first |

## Decision method

| Field | Rule |
|---|---|
| criteria | Data location and sensitivity, freshness, read or write, identity model, host support, cost, risk tier |
| preference order | "Reuse before build": 1) built-in Microsoft 365 capability; 2) Microsoft-built Copilot connector; 3) vendor-hosted MCP server or vendor connector after the section 06 vendor review; 4) custom integration component only when no earlier option meets the criteria |
| synced connector rule | Index with permissions mapped from the source; unmappable content is indexed for everyone only with the content owner's confirmation and no High-sensitivity data; otherwise live fetch or out of scope |
| output | Exactly one recommended pattern with trade-offs, the connection option, and the section 04 tier link |

## Reference design

| Field | Rule |
|---|---|
| system category | Customer relationship management, enterprise resource planning, IT service management, document and records management, human resources, communications, data and analytics platforms (vendor-neutral) |
| recommended pattern | From the catalog |
| connection option | Built-in, Microsoft-built connector, vendor-hosted (connected directly), or custom integration component (behind the central API gateway) |
| identity model | Delegated user by default |
| controls | Links to section 05 controls (DLP, labels, Conditional Access, audit) |
| risk tier | Link to section 04 criteria; writes to a system of record follow "AI prepares, the system approves" |
| owner | business owner (use case) and named application owner (component), glossary roles |

## Readiness item

| Field | Rule |
|---|---|
| area | tenant, environment, network, identity, residency |
| check | One verifiable statement |
| evidence | What proves the check |
| owner | Glossary role |
| single home | Section that owns the control (section 05 for control requirements; section 08 for configuration runbooks) |
| location | Each foundation page carries the checklist for its areas: `tenant-and-environments.md` (tenant, environment, residency), `network-runbook.md` (network), `identity-runbook.md` (identity); the overview lists the three in order |

## Tenant topology and residency

| Field | Rule |
|---|---|
| environments | Development (personal deployment), test (scoped test audience in production with nonproduction data, the default), production; dedicated test tenant only when justified and recorded |
| Multi-Geo | Multi-Geo for multinational organizations unless the organization relies on the EU Data Boundary; then Multi-Geo only after the security and compliance reviewer accepts losing EU Data Boundary scope (decision record) |
| residency behavior | Per service and data type (Copilot and Copilot Chat by Preferred Data Location; Cowork by Default Geography; synced connector content in the tenant region), each with status and date; gaps stated |
| hosting regions | Custom integration components follow the hosting design region rule |

## Network runbook item

Fields: endpoint or traffic class (Microsoft 365 required endpoints by category; Copilot WebSocket Secure; Cowork gateway and long-lived streaming; sign-in; Microsoft static egress to MCP servers), treatment (direct egress, bypass TLS inspection and proxy authentication, or the documented sign-in-domain decryption when the organization chooses proxy-based tenant restrictions), verification step, owner, source and status.

## Conditional Access reference policy

| Field | Rule |
|---|---|
| policy name | Placeholder naming pattern, for example `<prefix>-<scope>-<control>` |
| users or groups | Placeholders (pilot group, all users, administrators, agent identities) |
| target apps | Documented cloud apps or resources for Copilot (Office 365 group) and the Cowork host app, with status |
| conditions | Device platform, location (named locations), risk |
| grant controls | Implements the section 05 Identity and access controls without redefining them |
| rollout | Report-only first, then enforced; pilot group before all users |

No tenant identifiers or real values.

## Tenant restrictions option

Fields: option (universal tenant restrictions v2 through Global Secure Access, or proxy header injection), decryption needed (none, or the documented sign-in domains only), license, status, trade-off. The organization's choice; no default.

## Workflow design

| Field | Rule |
|---|---|
| process | Business process name and owner (business owner) |
| step | Ordered steps |
| AI role | assist, act with approval, or none |
| pattern | From the catalog |
| change type | consequential or not |
| approval point | user approval in Cowork (non-consequential changes) or system of record approval (consequential changes created as drafts or requests; existing approval and segregation-of-duties controls never bypassed) |
| data hand-off | What moves between steps and where it is stored |
| failure handling | Retries, fallback, user message |
| audit evidence | Purview audit, system of record history, workflow record |
| owner | Glossary role |
| template required | Mandatory before go-live for High-tier workflows (section 04); optional otherwise |

## Integration

Anything in the one inventory: a Microsoft-built connector, a vendor-hosted MCP server or vendor connector, a custom integration component, or a reverse-direction consumer (an organization app or non-Microsoft AI tool using the Work IQ API or Copilot Retrieval API; admin consent only after its record exists). Every integration has exactly one integration record.

## Custom integration component

An MCP server, custom-engine agent, connector back end, or automation workflow (for example an ITSM automation) that the organization or a business unit builds and hosts. Service level, hosting model, hosting region, logging, and resilience rules apply only to these; vendor-hosted and Microsoft-built options are governed by the section 06 vendor review and contract or by Microsoft's service terms.

## Integration record

| Field | Rule |
|---|---|
| type | Microsoft-built connector, vendor-hosted MCP server or vendor connector, custom integration component, or reverse-direction consumer |
| owner | Named owner (business owner for the use case; application owner for a custom integration component) |
| risk tier | Section 04 tier |
| business-critical classification | From the organization's business impact analysis; recorded by the business owner, confirmed by the platform owner |
| service level | Tier service level (custom integration components only); request and intake automation workflows record Medium even at High tier; the containment playbook keeps High |
| hosting model | Shared platform, business-unit hosted, vendor-hosted, or Microsoft-run |
| recertification date | Section 04 tier cadence (12, 6, or 3 months) |
| registry link | Agent 365 registry entry where one exists |
| vendor review | Date and outcome (section 06), for vendor-hosted MCP servers, vendor connectors, and non-Microsoft reverse-direction consumers |
| consented API permissions | Admin-consented permissions for reverse-direction consumers (granted only after the record exists) and app-only automation identities |
| billing link | Copilot Credits, pay-as-you-go, or metered APIs (section 03) |
| lifecycle | Reuses the section 04 stages: Requested → Approved → Published → Monitored → Recertified → Retired or blocked |
| home | A governance record in the section 06 catalog; section 08 is the single home of the inventory rule; the section 06 catalog page links to it |

## Hosting design

| Field | Rule |
|---|---|
| component type | MCP server, custom-engine agent, connector back end, or automation workflow |
| risk tier and service level | Low best effort; Medium 99.5% monthly, recovery within 1 business day, business-hours monitoring; High 99.9% monthly, recovery within 4 hours, monitored around the clock |
| hosting model | Shared hosting platform (default) or business-unit hosted (reference architecture, central API gateway, tier service level, integration record); other hosting needs a section 04 exception |
| hosting option | Organization's choice, with trade-offs (research R9) |
| hosting region | Same geography as the data processed (primary data location, or the Multi-Geo satellite geography of the users served); cross-geography or global services need a section 04 exception with a section 05 residency check |
| resilience | Zone redundancy (default, every tier); a second region in the same geography for High-tier and business-critical components, covered by the recovery test |
| gateway | Central API gateway for custom integration components, including custom-engine agent messaging endpoints where the channel lets the organization set the endpoint (Azure Bot Service with the Agents SDK); Foundry-published agents use Foundry's managed channel, with tool calls through the gateway; vendor-hosted MCP servers connect directly |
| authentication | Delegated user access (on-behalf-of) by default; managed identities for Azure resources; app-only only with least privilege, owner, and rotation (section 06) |
| secrets | Managed secret store; no secrets in code or packages |
| networking | Public HTTPS entry through the gateway; private back ends; on-premises systems reached over site-to-site VPN or ExpressRoute, never exposed directly; optional IP allow-listing of Microsoft's published egress (declarative agents and federated connectors static list, Cowork ranges; not agent-to-agent), never replacing token validation |
| monitoring and logging | Metadata only (operation, status, latency, correlation id, pseudonymous user id); content logging only temporarily for troubleshooting, approved by the security and compliance reviewer, default 30-day retention, automatic switch-off |
| environments | Development, test with nonproduction data and a scoped test audience, production (section 06 release pipeline); dedicated test tenant only when justified |
| response time | No North Star target; stay within documented host limits (stated with status) |
| cost | Attribution options named without a default (showback by tags, central funding, chargeback under section 03) |
| requirement label | Microsoft requirement or organization's choice, per item |

## ITSM flow

| Field | Rule |
|---|---|
| trigger | Event (Message center post, access request, credit request, approval or exception request, incident, user issue) |
| category | Ticket category consistent with the section 07 support tiers |
| routing | Queue or role |
| owner | Glossary role |
| destination section | Single home that decides (03, 04, 05, 07, 11) |
| automation level | Manual, assisted, or automatic; automatic blocking only for Critical-severity detections |
| automation identity | Managed identity of the automation, which is a custom integration component (High tier, integration record); group writes through an administrative-unit-scoped role; separate containment identity, alerted on use; Message center intake read-only |

## Message center intake record

Fields: post id, service (Microsoft 365 Copilot, Copilot Chat, Cowork, Agent 365, related Purview features), category, action-required date, tags, triage owner (platform owner), triage outcome (no action, inform, evaluate in section 11), evaluation link. Pulled daily through the documented Message center API (status in research R11).

## Containment playbook

| Field | Rule |
|---|---|
| detection | Source and severity from section 05 |
| blocking actions | Documented actions in the Microsoft 365 admin center, Microsoft Agent 365, Microsoft Entra, and Microsoft Purview, with status |
| automation | Automatic for Critical severity, with immediate notification and review; otherwise prepared and approved by the incident owner. Paths: generally available (session revocation, removal from the Cowork spending policy group, Microsoft Sentinel or Azure Logic Apps orchestration) and beta (agent identity disable, package block under the incident owner's delegated sign-in), each labeled with status (research R11) |
| targets | Section 05 response targets |
| evidence | Incident record, audit entries, follow-up review |

## Worked example

| Field | Rule |
|---|---|
| industry and persona | One of the four examples (FR-019), persona from section 07, entitlement from section 03 |
| workflow | Steps with AI role and approval points |
| pattern and connection option | From the catalog and preference order |
| extension type and tier | Links to sections 06 and 04 |
| controls | Links to section 05 |
| adoption wave | Link to section 07 |
| KPIs | Ids from section 09 |
| adaptation | How to adapt to another industry |

## Integration evidence

Fields: stage (section 10), evidence item (3–12 words in the section 10 stage table), producing activity (section 08 page), owner. Listed in one table on the overview (`index.md`), linking section 10. Section 10 stays the single home of gate criteria.

## Relationships

- A **reference design** recommends one **integration pattern** and one connection option.
- A **workflow design** uses one or more **integration patterns** per step and names the **integrations** it depends on.
- Every **integration** has one **integration record**; a **custom integration component** also has one **hosting design**.
- An **ITSM flow** routes to a destination section; the **containment playbook** acts on **integrations** recorded in the inventory.
- A **worked example** combines a persona (03, 07), a workflow design, patterns, integrations, controls (05), a wave (07), and KPIs (09).
