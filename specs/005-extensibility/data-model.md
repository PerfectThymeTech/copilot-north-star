# Data Model: Extensibility

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md)

The entities are documentation content structures, realized as tables and lists in the section 06 pages. Table formats are in [contracts/extensibility-artifacts.md](./contracts/extensibility-artifacts.md). Every default value is labeled "North Star default, adjustable".

## Extension type

| Field | Rule |
|---|---|
| type | One of: built-in capability; skill; plugin; connector (Copilot connector or Cowork connector); no-code agent; declarative agent; custom-engine agent |
| hosts | Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, as documented (source id, status) |
| build skills | business maker, pro developer, or platform team (see Maker persona) |
| hosting and compliance owner | Microsoft (runs on Copilot's orchestrator) or the organization (custom-engine agent, MCP server, API) |
| distribution unit | skill inside a plugin, plugin, app package, agent |
| data and action reach | read, write, external call |
| licensing or credit implication | link to section 03 |
| typical minimum risk tier | link to section 04; custom-engine agents never below Medium |

Decision path rule: smallest suitable type first (built-in → skill → plugin → connector → no-code agent → declarative agent → custom-engine agent); Copilot Studio requests are routed out of scope.

## Extension (catalog entry)

| Field | Rule |
|---|---|
| registry entry | Microsoft Agent 365 agent or tools registry (system of record for deployed extensions and owners) |
| governance record | Lightweight record holding fields the registries do not document: owner for Tools registry entries (plugins, skills, MCP servers), risk tier, recertification date, support contact, reuse count, catalog status; version of Tools registry entries comes from the package manifest in source control, and the governance record links to the source repository |
| scope | Extensions published to the organization through the Microsoft 365 admin center; personal skills and plugins or Agent Builder agents shared with specific people are user-managed and outside the catalog |
| fields | name, type, owner, version, hosts, dependencies (connectors, MCP servers, APIs), risk tier, audience, support contact, status, reuse count, recertification date |
| status | draft → in review → published → deprecated → retired; blocked is reachable from published or deprecated (Agents > Tools block or security incident), and unblocking returns to published or moves to retired |
| retirement | 30 days' notice to current users with a named replacement or migration steps before retirement or a breaking new major version; immediate removal allowed for security incidents |

Rule: search the catalog before building (reuse, configure, extend, build new).

## Connector pattern

| Field | Rule |
|---|---|
| pattern | synced Copilot connector; federated Copilot connector; Cowork connector (remote MCP server); API action |
| permission behavior | source ACLs honored (synced), user identity at query time (federated, MCP), as documented |
| freshness | indexed versus live |
| processing location | inside versus leaving the Microsoft 365 service boundary |
| runtime owner | Microsoft, organization, or vendor |
| authentication | user-delegated or application identity, as documented |

## MCP server hosting

| Host | Allowed tiers | Condition |
|---|---|---|
| Organization (platform team or named application owner) | Low, Medium, High | Security checks for the tier (section 05) |
| Vendor | Medium, High (never below Medium) | Vendor review passed |
| Individual maker or ad hoc | Not allowed | – |

## Pipeline stage

Stages: validate → package → test → approve → publish.

| Field | Rule |
|---|---|
| checks | per stage (for example structure and lint, package version, tests by tier, approver by tier, publish to audience) |
| evidence per tier | Low: catalog entry; Medium and High: pipeline run record, test results, approval record |
| requirement | Published to the organization through the admin center: Medium and High require source control and the automated pipeline (business makers' Medium-tier skills-only plugins use the platform team's shared pipeline); Low: source control recommended, manual packaging allowed with a catalog entry. Personal and user-shared extensions: user-managed, outside the pipeline |
| environments | development, test, production |
| preview tooling | versions pinned and labeled with status and date |

## Threat scenario (extension)

Fields: scenario, affected extension types, mitigation per tier, detection link to section 05. At least: prompt injection through instructions or grounded content; over-permissioned tools; data exfiltration through actions; malicious or compromised MCP server; skill instruction tampering; supply-chain risk in dependencies.

Adversarial testing depth: Low self-check against the threat list; Medium review against the threat model by a pro developer or the platform team; High red-team test before release and at each recertification, reviewed by the security and compliance reviewer.

## Vendor review

Fields: item (data handling and residency, permissions, publisher verification, security posture, support, change notification, exit and data deletion), evidence, decision, owner, review date. Applies to vendor-hosted MCP servers, external APIs, and partner extensions; consistent with the section 04 third-party rule.

## Test and operations

Pre-release tests per tier: functional, permission and data boundary, adversarial (depth above), host compatibility, cost. Post-release signals: usage, audit, quality, credit consumption, incidents, each with a Microsoft source, owner, and cadence. Recertification triggers: change of owner, model, data source, permissions, connector or MCP server, host, policy, or business process; cadence links to section 04.

## Maker persona

| Persona | Permitted types | Tiers |
|---|---|---|
| Business maker | skills, no-code agents | Low, Medium |
| Pro developer | plugins, declarative agents, connectors, MCP integrations | Any |
| Platform team | custom-engine agents, shared connectors and MCP servers, templates | Any |

High-tier extensions are always built or reviewed by pro developers or the platform team. A plugin package that contains only skills counts as a skill (business makers may build it at Low and Medium); any package with a connector, MCP server, or agent is a pro developer plugin. Each persona has training, templates, and a support channel.

## User-managed extensions

Documented behavior: sharing with specific people needs no admin approval; no single tenant setting turns it off. Enforceable controls: block publishers, plugins, or MCP servers in Agents > Tools; DLP; audit of plugin activity, including interactions with shared plugins (Copilot activities; a share event itself is not documented); monthly review of shared plugins in the registry. No enforceable size threshold exists; acceptable-use guidance asks users to publish to the organization through the admin center instead of sharing widely. Personal skills ("Only you" in Cowork; personal skills in Copilot Chat) and Agent Builder agents shared with specific people (monthly review of "Shared by creator" agents in the Agent registry) are user-managed in the same way. Documented built-in limits: a shared plugin can only do what the underlying Microsoft 365 controls allow, sharing grants the recipient no access they do not already have, and plugin connectors cannot be authorized on a user's behalf. The user-managed stance is recorded as a known product gap with compensating controls (owner: platform owner; revalidated at every review and re-decided when Microsoft adds a sharing control).

## Agent Builder sharing

Agents > Settings > Sharing controls org-wide sharing only (Learn default All users; direct sharing with specific people stays possible): North Star default Specific users or groups (trained business makers), expanded to All users at the Scale stage.

## Extensibility evidence

Fields: evidence item, producing capability, stage gate. Lives in the section 10 stage table as an "Extensibility evidence:" clause; section 06 explains how to produce it.

## Extensibility KPIs

Existing REU-L and REU-O in section 09 are extended; no new KPI ids.
