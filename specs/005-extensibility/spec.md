# Feature Specification: Extensibility

**Feature Branch**: `005-extensibility`

**Created**: 2026-11-18

**Status**: Draft

**Input**: User description: "In this spec I want you to focus on the extensibility (06-extensibility) aspect of implementing Microsoft 365 Copilot and Cowork within the organization. Also cover other platforms like Agent 365 or Purview if they are key for this. Document best practices, strategies, and considerations for establishing and managing extensibility for Microsoft 365 Copilot and Cowork within an organization. You are also allowed to completely rewrite the `docs\06-extensibility\index.md` and redesign all diagrams in this section and even change the design or get additional icons. Consider all other later sections after this one to only contain placeholder content, with the understanding that they will be expanded and refined in subsequent specifications. You can also redesign all existing diagrams in this section to better reflect the governance operating model and its components. Align to the design from previous sections. Consider the 900 word limit to be aspirational to ensure concise and focused documentation of the governance operating model. If you go beyond this limit, ensure that the additional content adds significant value and clarity to the governance framework being described."

## Context

The North Star documentation already has a foundation for section `06-extensibility`: one overview page with the extension types (built-in, skill, plugin and connector, no-code agent, declarative agent, custom-engine agent), a nine-step lifecycle, a pointer to the risk tiers, reuse and catalog practices, recertification triggers, three worked examples, and three diagrams (D-06-01 generic decision tree and D-06-02 generic lifecycle, both inline Mermaid; D-06-03 product-specific extension landscape `.drawio.svg` in the older style). Sections 03 (licensing and cost), 04 (governance operating model), and 05 (security, compliance, and responsible AI) are complete. They define the risk tiers, approvers, and lifecycle gates (04), and the security checks per tier, Microsoft Entra Agent ID, plugin and MCP controls, and threat scenarios (05). Several deferred entries point to section 06: threat models and red-team scenarios for skills and plugins, the vendor review questionnaire for external services, plugin CI/CD, packaging, and manifest versions, and plugin, skill, and connector build and publish mechanics.

This feature turns section 06 into the single home for **how** the organization designs, builds, connects, publishes, operates, and scales extensions for Microsoft 365 Copilot and Copilot Cowork: skills, plugins, connectors (Copilot connectors and Cowork connectors as remote MCP servers), and agents (no-code, declarative, custom-engine). Governance decisions (tiers, approvers, lifecycle gates) stay in section 04 and security control configuration in section 05; section 06 adds the engineering and delivery practice that satisfies them. Microsoft Agent 365 (agent and tools registries) and Microsoft Purview (protection and evidence for agents and their data) are covered where they shape extensibility. Copilot Studio remains out of scope.

## Clarifications

### Session 2026-11-18

- Q: Which kinds of makers should be allowed to build which extension types? → A: Business makers build skills and no-code agents at Low and Medium tier only; pro developers build plugins, declarative agents, connectors, and MCP integrations at any tier; the platform team builds custom-engine agents, shared connectors and MCP servers, and templates; High-tier extensions are always built or reviewed by pro developers or the platform team (North Star default, adjustable).
- Q: Who may host the remote MCP servers and APIs that plugins and agents connect to? → A: Organization-hosted MCP servers (platform team or a named application owner) at any tier; vendor-hosted servers only after the vendor review and never below Medium tier; servers run by individual makers or set up ad hoc are not allowed (North Star default, adjustable).
- Q: Which extensions must go through source control and an automated build and release pipeline? → A: Medium and High tier extensions published to the organization through the Microsoft 365 admin center require source control and an automated pipeline (validate, package, test, approve, publish); business makers' Medium-tier skills-only plugins use a shared pipeline run by the platform team; Low tier extensions published to the organization are recommended to use source control and may be packaged manually with a catalog entry. Personal skills and plugins shared with specific people are user-managed and outside the pipeline and catalog, because no tenant control prevents them (North Star default, adjustable).
- Q: Where should the extension catalog live? → A: The Microsoft Agent 365 agent and tools registries are the system of record for deployed extensions; a lightweight governance record per extension holds the fields the registries do not document (owner for Tools registry entries, risk tier, recertification date, support contact, reuse count, catalog status) and links to the registry entry; the version of plugins, skills, and MCP servers comes from the package manifest in source control, and the governance record links to the source repository.
- Q: How much adversarial testing (red-teaming) should each risk tier get before release? → A: Low: maker self-check against the threat list; Medium: review against the threat model by a pro developer or the platform team; High: adversarial red-team test before release and at each recertification, reviewed by the security and compliance reviewer (North Star default, adjustable).
- Q: How deep should the guidance go for custom-engine agents? → A: Cover when to choose one, what the organization owns (hosting, models, data handling, compliance evidence), and how it is published and governed in Microsoft 365 (registry, audience, risk tier never below Medium), with a reference to Microsoft's tooling; the Azure hosting architecture is deferred to a later specification.
- Q: How should the guidance handle users who share their own Cowork plugins directly with specific colleagues? → A: State the documented behavior (no admin approval for sharing with specific people; no single tenant setting to turn it off) and rely on enforceable controls: block publishers, plugins, or MCP servers in Agents > Tools, DLP, audit of plugin activity, including interactions with shared plugins (Copilot activities; a share event itself is not documented), and a monthly review of shared plugins in the registry; there is no enforceable size threshold, so acceptable-use guidance asks users to publish to the organization through the admin center instead of sharing widely (North Star default, adjustable).
- Q: Who may share agents built in Agent Builder? → A: Agents > Settings > Sharing, which controls org-wide sharing only (direct sharing with specific people stays possible, verified 2026-11-19), is set to Specific users or groups (the group of business makers who completed maker training) and expanded to All users at the Scale stage (North Star default, adjustable).
- Q: How much notice should users get before an extension is retired or replaced by a breaking new major version? → A: 30 days' notice to current users with a named replacement or migration steps; immediate removal remains allowed for security incidents through the section 05 incident response (North Star default, adjustable).

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Choose the right extension type (Priority: P1)

A platform owner, enterprise architect, or maker receives a request and needs to decide quickly which extension type fits (built-in capability, skill, plugin, connector, no-code agent, declarative agent, custom-engine agent), which hosts it runs in (Microsoft 365 Copilot, Copilot Chat, Copilot Cowork), and what that choice implies for build effort, hosting, compliance ownership, cost, and risk tier.

**Why this priority**: Every other extensibility activity depends on choosing the smallest suitable type; wrong choices create duplicate assets, unsupported hosts, and avoidable risk.

**Independent Test**: Given ten sample requests, a reader using only the extension type guidance selects the intended type and host for at least 9 of 10.

**Acceptance Scenarios**:

1. **Given** a request, **When** the reader follows the decision path, **Then** they reach exactly one recommended type, with the host support, ownership, and cost implications stated.
2. **Given** two candidate types, **When** the reader compares them, **Then** a capability comparison shows host support, build skills needed, hosting and compliance ownership, reuse, and licensing or credit implications with sources and status.
3. **Given** a request for Copilot Studio, **When** the reader checks scope, **Then** the guidance routes it out of scope without a design.

---

### User Story 2 - Build skills and plugins to an enterprise standard (Priority: P1)

Makers and developers need an authoring standard for skills and plugins (structure, instructions, packaging, manifests, versioning, secrets handling), environments from development to production, source control, and an automated build and release pipeline, so that extensions are consistent, reviewable, and reproducible.

**Why this priority**: Skills and plugins are the unit of reuse and distribution for Cowork and Copilot; without a build standard, review and recertification cannot scale.

**Independent Test**: For a sample Cowork plugin with two skills and one remote MCP connector, the reader produces a build plan covering structure, manifest version, environment promotion, pipeline stages, and release evidence using only the build guidance.

**Acceptance Scenarios**:

1. **Given** a new skill, **When** the maker follows the authoring standard, **Then** they know the required files, instruction quality rules, and what must not be embedded (secrets, personal data).
2. **Given** a plugin change, **When** it is released, **Then** the guidance states how the version changes, which pipeline stages run (validate, package, test, approve, publish), and which evidence is attached for its risk tier.
3. **Given** preview tooling, **When** it is used in the pipeline, **Then** the guidance states how versions are pinned and labeled with status and date.

---

### User Story 3 - Connect data and actions safely (Priority: P2)

Developers and security and compliance reviewers need patterns for connecting extensions to organizational data and actions: Copilot connectors (synced and federated), Cowork connectors (remote MCP servers), APIs called by agents and plugins, authentication patterns, MCP server hosting and ownership, a threat model with red-team scenarios for skills and plugins, and a vendor review for external services.

**Why this priority**: Connectors and MCP servers widen data reach and enable actions; they are where most extension risk sits and where section 05 deferred the threat model and vendor review.

**Independent Test**: For a sample plugin that writes to a line-of-business system through a remote MCP server, the reader selects the connector pattern, authentication approach, hosting owner, the applicable threat scenarios with mitigations, and the vendor review items.

**Acceptance Scenarios**:

1. **Given** external data to ground Copilot, **When** the developer chooses a pattern, **Then** the guidance compares synced and federated Copilot connectors and Cowork connectors with permission behavior, freshness, and ownership.
2. **Given** a remote MCP server, **When** it is designed, **Then** the guidance states who owns and hosts it, how it authenticates users, and which data leaves the Microsoft 365 service boundary.
3. **Given** a skill or plugin under review, **When** the reviewer applies the threat model, **Then** they find red-team scenarios with expected mitigations scaled by risk tier.
4. **Given** a third-party service, **When** it is assessed, **Then** a vendor review questionnaire covers data handling, permissions, publisher verification, security, support, and exit.

---

### User Story 4 - Publish, distribute, and catalog extensions (Priority: P2)

Platform owners need to publish approved extensions to the right audience, keep one catalog of what exists, enable reuse across business units, manage versions and deprecation, and use the Microsoft 365 admin center and Microsoft Agent 365 registries as the enforcement points.

**Why this priority**: Without a catalog and controlled distribution, duplicates and unmanaged extensions grow faster than governance can review them.

**Independent Test**: The reader traces an approved plugin from approval to publication for a specific group, its catalog entry, a version update, and its deprecation, naming the control at each step.

**Acceptance Scenarios**:

1. **Given** an approved extension, **When** it is published, **Then** the guidance states where (admin center Agents and Tools, agent registry), to which audience, and how users find and install it.
2. **Given** a catalog entry, **When** a maker searches before building, **Then** the entry shows owner, hosts, dependencies, risk tier, support contact, and status, and shows or links to the version (Tools registry entries link to the source repository).
3. **Given** a new version or a retired extension, **When** it is rolled out or removed, **Then** the guidance states the notice period (30 days, North Star default, adjustable), how users are moved to the replacement, and how access is removed.

---

### User Story 5 - Test, operate, and recertify extensions (Priority: P2)

Makers, operations and support, and platform owners need a quality and operations practice for extensions: what to test before release (functional, permission, adversarial, host compatibility, cost), how to monitor usage, quality, credit consumption, and incidents after release, and when to recertify or retire.

**Why this priority**: Extensions degrade when models, data, permissions, or hosts change; operations evidence feeds recertification in section 04.

**Independent Test**: For a sample declarative agent, the reader lists the pre-release tests by risk tier, the signals monitored after release with their data sources, and the triggers that start recertification.

**Acceptance Scenarios**:

1. **Given** an extension ready for release, **When** tests are planned, **Then** the guidance lists the minimum tests per risk tier and states that detailed test packs and evaluation metrics are deferred to section 11.
2. **Given** an extension in production, **When** it is monitored, **Then** the guidance names the usage, audit, and cost signals and their Microsoft sources.
3. **Given** a change to model, data, permissions, connector, owner, or host, **When** it occurs, **Then** the guidance states whether it triggers recertification and links to the section 04 recertification cadence.

---

### User Story 6 - Scale extensibility across the enterprise (Priority: P3)

The program lead, platform owner, and enterprise architect need an extensibility operating approach: who may build which types (maker enablement by type and tier), shared templates and components, a maker community, reuse targets, cost per extension, and the evidence that the organization is ready to scale extensibility at each maturity stage.

**Why this priority**: Scaling depends on the earlier stories working; it turns individual extensions into a managed portfolio.

**Independent Test**: The reader outlines a maker enablement model (who builds what, with which templates and support) and the reuse and cost measures for a sample organization with five business units.

**Acceptance Scenarios**:

1. **Given** makers with different skills, **When** enablement is planned, **Then** the guidance maps maker personas to permitted extension types and tiers, with required training and templates.
2. **Given** a growing portfolio, **When** it is reviewed, **Then** reuse and cost measures are defined in or linked to the measurement section.
3. **Given** a maturity stage gate, **When** extensibility readiness is assessed, **Then** the evidence is stated in the roadmap stage table and explained in section 06.

### Edge Cases

- A host does not support an extension type or feature (for example a skill attached to an agent is not reusable, or a no-code agent cannot act on external services): the guidance must state documented host limits with status and date.
- A plugin bundles a skill that cannot be blocked separately from its package: the guidance must state the documented control granularity and how to design packages around it.
- A maker sets up a personal MCP server for a plugin: not allowed by the hosting default; the plugin is not approved until the server moves to an organization-hosted or reviewed vendor-hosted runtime.
- A remote MCP server is owned by another team or a vendor and changes without notice: the guidance must state ownership, versioning, and change notification expectations and the recertification trigger.
- A user shares a self-built Cowork plugin with specific people, bypassing organization-wide approval: the guidance states the documented behavior (no admin approval for sharing with specific people; no single tenant setting to turn it off) and relies on enforceable controls: blocking publishers, plugins, or MCP servers in Agents > Tools, DLP, audit of plugin activity, including interactions with shared plugins (Copilot activities; a share event itself is not documented), and a monthly review of shared plugins in the registry; no enforceable size threshold exists, so acceptable-use guidance asks users to publish to the organization through the admin center instead of sharing widely; built-in limits: a shared plugin can only do what the underlying Microsoft 365 controls allow, sharing grants the recipient no access they do not already have, and plugin connectors cannot be authorized on a user's behalf [S-126]; the user-managed stance is recorded as a known product gap with compensating controls (owner: platform owner; revalidated at every review and re-decided when Microsoft adds a sharing control).
- A maker shares an Agent Builder agent with specific people: user-managed in the same way; the setting in Agents > Settings > Sharing limits only org-wide sharing (to trained makers), not direct sharing, plus the monthly review of agents shown as "Shared by creator" in the Agent registry, blocking, DLP, and audit.
- A user uploads a personal skill ("Only you" in Cowork, or a personal skill in Copilot Chat): user-managed and outside the catalog and pipeline; acceptable-use guidance, DLP, and audit apply.
- Preview developer tooling or manifest schemas change: versions are pinned and labeled; the section 04 preview rule applies for High-tier extensions.
- An extension's owner leaves: the ownerless process in section 04 applies.
- A partner or store agent duplicates an internal extension: the catalog decides reuse versus retire.
- A connector indexes content with broader permissions than intended: the guidance must state how source permissions are honored and how to test it.
- A request needs Copilot Studio: out of scope; routed without design.

## Requirements *(mandatory)*

### Functional Requirements

**Scope, structure, and conventions**

- **FR-001**: The guidance MUST deepen the existing section `06-extensibility` by adding pages inside that section folder and linking them from the section page; changes to other sections are limited to the minimal additions required by FR-020 (measurement KPIs), FR-021 (roadmap stage evidence), FR-022 (appendix registers), FR-023 (resolved or re-pointed deferred entries), and links from existing pages, without restructuring them. Minimal factual corrections in other sections are allowed when they conflict with verified extensibility facts, each recorded in the decision log. Sections 07 to 11 remain placeholders.
- **FR-002**: The section overview page `docs/06-extensibility/index.md` MAY be completely rewritten; the rewritten page MUST remain a stand-alone overview that follows the section-page contract, MUST route readers to every new page through a reading path that states the question each page answers, and MUST keep or re-point the existing deferred entries.
- **FR-003**: All diagrams in section 06 (currently D-06-01 to D-06-03: two inline Mermaid diagrams and one product-specific `.drawio.svg`) MAY be redesigned or replaced. Product-specific diagrams MUST use the reference-architecture style of sections 03 to 05 (white canvas, titled boundary boxes, official icons with product names, numbered steps explained in a Steps list). Replaced or renumbered diagram ids MUST be updated everywhere they are referenced.
- **FR-004**: Every page in section 06 MUST carry both a generic and a product-specific diagram and follow the foundation conventions (summary, purpose and audience, key considerations, concise recommendations, security/governance/measurement implications, known limitations with status and verification date, deferred detail, related sections, Microsoft Learn references).
- **FR-005**: Additional official Microsoft icon sets MAY be obtained. Every set MUST come from an official Microsoft source, be recorded in the source register, be used unmodified, and never be committed; where no official icon exists, the existing fallback rule applies.
- **FR-006**: Pages SHOULD stay within about 400 to 900 words outside diagrams and references; the limit is aspirational. A page (including an edited page in another section) MAY exceed 900 words when the additional content adds significant value and records a one-sentence `length-justification`.

**Extension types (US1)**

- **FR-007**: The guidance MUST define a decision path that leads from a request to exactly one recommended extension type (built-in capability, skill, plugin, connector, no-code agent, declarative agent, custom-engine agent) and the target hosts (Microsoft 365 Copilot, Copilot Chat, Copilot Cowork), smallest suitable type first.
- **FR-008**: The guidance MUST provide a capability comparison of the extension types covering host support, build skills needed, hosting and compliance ownership, reuse and distribution unit, data and action reach, licensing or credit implications (linked to section 03), and typical minimum risk tier (linked to section 04), with sources and status.
- **FR-008a**: For custom-engine agents, the guidance MUST cover when to choose one, what the organization owns (hosting, models, data handling, compliance evidence), and how it is published and governed in Microsoft 365 (registry, audience, risk tier never below Medium, North Star default, adjustable), with a reference to Microsoft's tooling. The Azure hosting architecture, model selection, and runtime operations are deferred to a later specification.

**Build standard (US2)**

- **FR-009**: The guidance MUST define an authoring standard for skills and plugins: required structure, instruction quality rules, packaging, manifest and version rules, dependency declaration, and what must not be embedded (secrets, personal data, tenant identifiers).
- **FR-010**: The guidance MUST define environments (development, test, production), source control, and a build and release pipeline with stages (validate, package, test, approve by tier, publish) and the evidence attached per risk tier, including how preview tooling versions are pinned. North Star default, adjustable: Medium and High tier extensions published to the organization through the Microsoft 365 admin center require source control and the automated pipeline (business makers' Medium-tier skills-only plugins use a shared pipeline run by the platform team); Low tier extensions published to the organization are recommended to use source control and may be packaged manually with a catalog entry; personal skills and plugins or Agent Builder agents shared with specific people are user-managed and outside the pipeline. This resolves the deferred "plugin CI/CD, packaging, and manifest version guidance" (06) and "plugin, skill, and connector build and publish mechanics" (08).

**Connectors and actions (US3)**

- **FR-011**: The guidance MUST compare data and action connection patterns: Copilot connectors (synced, federated), Cowork connectors (remote MCP servers), and API actions in agents and plugins, covering permission behavior, data freshness, where data is processed, who hosts and owns the runtime, and status.
- **FR-012**: The guidance MUST define authentication and authorization patterns for connectors and MCP servers (user-delegated versus application identity, least privilege, secret storage), consistent with section 05 identity guidance, and state which data leaves the Microsoft 365 service boundary. MCP server hosting follows the North Star default, adjustable: organization-hosted servers (platform team or a named application owner) at any tier; vendor-hosted servers only after the vendor review and never below Medium tier; servers run by individual makers or set up ad hoc are not allowed.
- **FR-013**: The guidance MUST provide a threat model for skills, plugins, connectors, and agents with red-team scenarios (at least prompt injection through instructions or grounded content, over-permissioned tools, data exfiltration through actions, malicious or compromised MCP server, skill instruction tampering, supply-chain risk in dependencies) and expected mitigations scaled by risk tier, linking section 05 for detection and incident response. Adversarial testing depth (North Star default, adjustable): Low, maker self-check against the threat list; Medium, review against the threat model by a pro developer or the platform team; High, adversarial red-team test before release and at each recertification, reviewed by the security and compliance reviewer. This resolves the deferred threat model entries from section 05.
- **FR-014**: The guidance MUST provide a vendor review questionnaire for external services and partner extensions (data handling and residency, permissions, publisher verification, security posture, support, change notification, exit and data deletion), consistent with the third-party rule in section 04. This resolves the deferred vendor review entry from section 05.

**Publish and catalog (US4)**

- **FR-015**: The guidance MUST describe publishing and distribution through the Microsoft 365 admin center (Agents, Tools, availability by audience and publisher) and the Microsoft Agent 365 registries, including user-shared Cowork plugins (documented behavior plus the enforceable controls in the edge cases) and organization-wide approval, with status and verification date, linking section 04 for approvers.
- **FR-016**: The guidance MUST define the extension catalog as the Microsoft Agent 365 agent and tools registries (system of record for deployed extensions and owners) plus a lightweight governance record per extension for fields the registries do not document (fields overall: owner, version, hosts, dependencies, risk tier, support contact, status, reuse count, recertification date; registry fields verified on Microsoft Learn; the governance record holds the owner of Tools registry entries, and their version comes from the package manifest in source control, and the governance record links to the source repository), the scope of the catalog (extensions published to the organization; personal and user-shared extensions are user-managed), the search-before-build rule, versioning and rollout of updates, and deprecation and retirement that removes access, with 30 days' notice to current users and a named replacement or migration steps before retirement or a breaking new major version (North Star default, adjustable); immediate removal remains allowed for security incidents through the section 05 incident response.

**Test and operate (US5)**

- **FR-017**: The guidance MUST define minimum pre-release tests per risk tier (functional, permission and data boundary, adversarial at the depth set in FR-013, host compatibility, cost), deferring detailed test packs and evaluation metrics to section 11.
- **FR-018**: The guidance MUST define post-release operations for extensions: usage, audit, quality, credit consumption, and incident signals with their Microsoft sources, owner, and cadence, plus recertification triggers linked to the section 04 recertification cadence.

**Scale (US6)**

- **FR-019**: The guidance MUST define a maker enablement model mapping maker personas to permitted extension types and risk tiers (North Star default, adjustable: business makers build skills and no-code agents at Low and Medium tier only; pro developers build plugins, declarative agents, connectors, and MCP integrations at any tier; the platform team builds custom-engine agents, shared connectors and MCP servers, and templates; High-tier extensions are always built or reviewed by pro developers or the platform team; a plugin package that contains only skills counts as a skill, while any package with a connector, MCP server, or agent is a pro developer plugin; org-wide Agent Builder sharing is limited to Specific users or groups, meaning trained business makers, and expanded to All users at the Scale stage), required training and templates, and the community and reuse practices that let extensibility scale across business units.

**Cross-section integration**

- **FR-020**: Extensibility KPIs MUST be defined in, or linked to, the measurement section's KPI table, preferring extensions of the existing REU-L and REU-O definitions over new KPI ids.
- **FR-021**: The roadmap section's stage table MUST stay the single home of gate criteria; each stage's exit criteria MUST gain a short "Extensibility evidence:" clause (about 3–12 words), and the extensibility guidance MUST explain how to produce each item and link to the roadmap rather than restating gate criteria.
- **FR-022**: The guidance MUST update the appendix registers (glossary, source register, diagram index, decision log, traceability, revalidation checklist) and record divergences from earlier statements in the decision log.
- **FR-023**: The guidance MUST resolve the deferred entries pointing to section 06 that fall within its scope (threat model and red-team scenarios for skills and plugins; vendor review questionnaire; plugin CI/CD, packaging, and manifest versions; plugin, skill, and connector build and publish mechanics) and update the pointing entries in sections 05, 06, and 08. "Certification evidence templates per tier" (04), "worked examples per persona and industry" (08), and "plugin and agent test packs and evaluation metrics" (11) stay deferred. No deferred entry may be orphaned.

**Verification and confidentiality**

- **FR-024**: All product and licensing claims MUST be verified against official Microsoft sources (Microsoft Learn preferred), cited in the source register, and labeled with status and verification date where preview, limited, or changing. Copilot Studio MUST NOT be used as a design basis, and no customer-specific information, tenant identifiers, or secrets MUST be included.

### Key Entities *(include if feature involves data)*

- **Extension type**: built-in capability, skill, plugin, connector, no-code agent, declarative agent, custom-engine agent; attributes: hosts, build skills, hosting and compliance owner, distribution unit, data and action reach, licensing or credit implication, typical minimum risk tier, status.
- **Extension**: an instance in the catalog (registry entry plus governance record); attributes: name, type, owner, version, hosts, dependencies (connectors, MCP servers, APIs), risk tier, audience, support contact, status (draft, in review, published, deprecated, retired, blocked; blocked is reachable from published or deprecated, and unblocking returns to published or moves to retired), reuse count, recertification date.
- **Connector pattern**: synced Copilot connector, federated Copilot connector, Cowork connector (remote MCP server), API action; attributes: permission behavior, freshness, processing location, runtime owner, authentication.
- **Pipeline stage**: validate, package, test, approve, publish; attributes: checks, evidence per tier, owner.
- **Threat scenario (extension)**: scenario, affected extension types, mitigation per tier, detection link to section 05.
- **Vendor review**: questionnaire items, evidence, decision, owner, review date.
- **Maker persona**: persona, permitted extension types and tiers, training, templates, support channel.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A reader selects the intended extension type and host for at least 9 of 10 sample requests in under 15 minutes using only the extension type guidance.
- **SC-002**: A maker produces a complete build plan (structure, version, environments, pipeline stages, evidence) for a sample Cowork plugin in under 30 minutes.
- **SC-003**: For a sample plugin with a remote MCP server, a reviewer identifies at least 5 applicable threat scenarios with mitigations and completes the vendor review in under 45 minutes.
- **SC-004**: A platform owner traces an extension from approval through publication, update, and retirement, naming the control at each step, using only the publish and catalog guidance.
- **SC-005**: For a sample extension, a reader lists the minimum tests for its tier and at least four post-release signals with their sources.
- **SC-006**: 100% of product and licensing claims in section 06 cite an official source with a verification date; 0 unlabeled preview or changing claims remain.
- **SC-007**: 100% of pages in section 06 meet the foundation conventions, carry both diagram tiers in the reference style, pass the documentation validator with 0 failures, and either stay within 900 words or record a justification.
- **SC-008**: A first-time reader finds the right extensibility page for five sample questions (for example "skill or plugin?", "how do we release a plugin?", "how do we connect a line-of-business system?", "where do users find approved extensions?", "when must an extension be recertified?") from the section overview in under 5 minutes.
- **SC-009**: The deferred entries in scope are resolved, out-of-scope entries are re-pointed where needed, and no deferred entry pointing to section 06 is orphaned.
- **SC-010**: Every maturity stage in the roadmap stage table has an "Extensibility evidence:" clause, and the extensibility guidance explains how to produce each item without restating gate criteria.

## Assumptions

- Commercial cloud is assumed; government and sovereign cloud differences are labeled as caveats.
- Section 04 remains the single home for risk tiers, approvers, lifecycle gates, and recertification cadence; section 05 for security controls, Entra Agent ID, detection, and incident response; section 03 for licensing and credits. Section 06 links to them and adds engineering and delivery practice.
- Microsoft Agent 365 and Microsoft Purview are covered where they shape extensibility (registries, tool controls, protection and evidence for agents and their data); their general configuration stays in sections 04 and 05.
- Microsoft developer tooling is described at the level of practice and status, not as step-by-step tutorials: Work IQ Dev Tools (`wiqd` CLI) as the recommended pro-code tool for plugins and declarative agents, Microsoft 365 Agents Toolkit for existing projects and custom-engine agents, and Microsoft 365 Agents SDK for custom-engine agents. Their status is labeled with the verification date (Learn pages conflict on whether Work IQ Dev Tools is generally available or preview, verified 2026-11-18).
- Pipeline guidance is tool-agnostic (any source control and CI system) unless Microsoft documents a specific mechanism.
- North Star defaults are labeled "North Star default, adjustable" and are not Microsoft guidance.
- The existing validator, reference diagram helper, icon sets, and appendix registers from features 001 to 004 are reused.
- The researcher's draft in `docs/reference/` may be used as input only; official sources win where they differ.
