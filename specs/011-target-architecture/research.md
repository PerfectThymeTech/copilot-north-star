# Research: Target Architecture

**Feature**: 011-target-architecture | **Date**: 2026-11-26 | **Spec**: [spec.md](./spec.md)

Inputs:
- the spec and its 20 clarifications;
- an inventory of the 75 content pages of sections 03 to 11 (title and summary);
- the 132 decision records;
- the capability unlock table in section 10;
- two Microsoft Learn research passes, verified 2026-11-26: quality attributes and client surfaces (report A), and AI outside the platform, connected services, and icon sets (report B);
- spot checks of the two new model-provider pages.

The researcher's draft in `docs/reference/` (logical layers: users and personas, experience, extensibility, data and actions, control plane, observability) is input only; it confirms the seven components.

Plan-phase decisions asked during `/speckit-plan` (recorded in the spec as "plan decision 2026-11-26"):

- **New model providers:** a minimal factual addition to section 05 compliance and privacy, recorded in a decision record (user chose A).
- **Component names:** keep all seven (user chose A).

## R1 – Page structure and file names

**Decision**: An overview plus seven view pages, flat in `docs/02-target-architecture/`, each answering one reader question.

| Page | Layer | Reader question | Holds |
|---|---|---|---|
| `index.md` | All | "What is the platform, and where do I read more?" | Platform summary; the seven components at a glance; architecture-on-a-page poster; hero illustration; reading path to the seven pages and to sections 03 to 11; roles |
| `context-and-capabilities.md` | 1 | "What does the platform do, for whom, and why is it shaped this way?" | Business capabilities; personas; scope boundary (Copilot Studio label, single tenant, commercial cloud); 6 architecture principles; architecture decisions at a glance (19) |
| `logical-architecture.md` | 2 | "Which components and building blocks make up the platform?" | Component model and responsibilities; the building block catalog (7 tables, 44 building blocks); trust boundaries named and linked to the flows page |
| `solution-architecture.md` | 3 | "Which Microsoft products realize it, under which licenses, where?" | Products by boundary; license baseline; the single production tenant; regions and residency; quality attributes table; detailed product view |
| `integrations.md` | 2–3 | "How does the platform reach other systems?" | 11 integration paths; third-party agents; links to the section 08 worked examples; integrations illustration |
| `dependencies-and-maturity.md` | 3, 5 | "What must exist first, and what arrives at which stage?" | Dependency tables (internal, Microsoft, organizational); building blocks by maturity stage; maturity journey illustration |
| `data-identity-security-flows.md` | 4 | "Where does data go, and which controls apply on the way?" | Seven trust boundaries; control families per boundary; five reference flows; Microsoft-connected services; AI outside the platform; client surfaces and devices; trust boundaries illustration |
| `operations-governance-adoption.md` | 5 | "Who runs the platform, and how does it stay current?" | Six program functions; roles; component-to-function matrix; section 02 currency rule |

**Rationale**:
- The five layers follow constitution Principle III.
- Integrations and dependencies get their own pages because the description asks for them explicitly.
- The principles and decisions sit in layer 1 because they explain the "why".
- The building block catalog sits on the logical architecture page because it is the component model's detail. A product column links it to layer 3.

**Alternatives considered**:
- A single page: rejected in the clarifications.
- An eighth "principles and decisions" page: rejected because FR-001 lists seven view pages.
- The catalog on the solution architecture page: rejected because that page also carries the quality attributes and would exceed any reasonable length.

## R2 – Component names

**Decision**: Keep the seven components and their names: Users and personas, Microsoft 365 Copilot experience, Copilot Cowork experience, Extensibility plane, Data and action plane, Control plane, Observability.

This is plan decision 2026-11-26; the user chose A.

**Rationale**:
- Learn now says "Microsoft Copilot" (formerly Microsoft 365 Copilot) and "Microsoft Copilot Chat" [S-020].
- The SLA and other Learn pages still say "Microsoft 365 Copilot app" (report A).
- DR-025 and DR-028 kept the glossary names, and all sections use them.
- No better name was found for the other six components, and a rename would touch every section for no reader benefit.
- The naming note on `solution-architecture.md` is dated.

**Alternatives considered**:
- "Microsoft Copilot experience".
- "Copilot experience".

Both were rejected (above).

## R3 – Building block catalog and coverage

**Decision**: 44 building blocks (4 to 9 per component) plus six program functions. Each building block has exactly one owning page.

The draft is in the session file `catalog-011-draft.json`; the final names are set when `logical-architecture.md` is written.

| Component | Building blocks (owning page) |
|---|---|
| Users and personas (4) | Personas and scenarios (07 personas-and-scenarios); Entitlements and group-based licensing (03 entitlements-and-license-planning); Champions and Frontier subset (07 champions-and-community); Makers and developers (06 maker-enablement) |
| Microsoft 365 Copilot experience (6) | Copilot Chat (10 capabilities-and-controls); Microsoft 365 Copilot (Premium) (03 purchasing-and-bundles); Client surfaces (08 network-runbook); Agents in Copilot (06 extension-types); Pay-as-you-go billing (03 credit-budgeting-and-forecasting); Models and AI providers (11 model-evaluation) |
| Copilot Cowork experience (5) | Cowork tasks with approval (05 control-baseline); Spending policies (03 spending-policy-patterns); Cowork model templates (11 pilots-and-release-timing); Cowork plugins and skills (06 connectors-and-actions); Cowork browsing and files (05 compliance-and-privacy) |
| Extensibility plane (6) | Extension types (06 extension-types); Build standard and release pipeline (06 release-pipeline); Publishing and catalog (06 publishing-and-catalog); Extension threat model and vendor review (06 extension-threat-model); Testing and test packs (11 quality-evaluation); Custom-engine agents and approved models (06 testing-and-operations) |
| Data and action plane (8) | Microsoft Graph and Microsoft 365 content (08 integration-patterns); Work IQ (08 integration-patterns); Copilot connectors (06 connectors-and-actions); Remote MCP servers (08 reference-designs); Custom integration components (08 hosting-architecture); Workflows and systems of record (08 workflow-design); ITSM integration (08 itsm-integration); Tenant, environments, and residency (08 tenant-and-environments) |
| Control plane (9) | Identity and access (05 identity-and-access); Managed devices (08 identity-runbook); Data protection (05 data-protection); Oversharing remediation (05 oversharing-remediation); Agent and extension lifecycle and security (04 agent-and-extension-lifecycle); Threat protection and incident response (05 threat-protection); Compliance and privacy (05 compliance-and-privacy); Responsible AI (05 responsible-ai); Copilot settings and release preferences (11 pilots-and-release-timing) |
| Observability (6) | Usage reports and Copilot Dashboard (09 data-sources); Cost management and showback (03 usage-tracking-and-showback); Audit and DSPM for AI (11 detection-rules); Agent 365 observability (04 monitoring-and-improvement); Measurement data foundation (09 measurement-data-foundation); KPIs and reporting views (09 kpi-catalog) |

**Coverage (FR-020, SC-013)**: the coverage script reaches all 75 content pages. The pages reach section 02 through:
- 39 owning-page links;
- the six program functions (R11);
- five links from the view pages:
  - the section 08 worked examples and integration operations from `integrations.md`;
  - section 05 agent and extension security and incident response from `data-identity-security-flows.md`;
  - the section 06 build standard from `logical-architecture.md`.

The quickstart repeats the check against the written pages.

**Glossary**: existing terms are reused, for example Copilot Credit, spending policy, Frontier, Work IQ, Copilot connector, MCP server, plugin, skill, and sensitivity label. Only terms not yet defined are added: "Building block", "Program function", "Microsoft-connected services", and "AI outside the platform". "Microsoft-connected services" is defined through each service's processor role as Microsoft documents it (Microsoft subprocessor, independent processor, Microsoft as controller, or not documented, as for Cowork browsing; R6), not as services that all work under their own terms (analysis decision 2026-11-26, fifth pass).

**Alternatives considered**: one building block per page (75), or 2 to 3 per component. Both were rejected in the clarifications.

**Catalog rules (analysis decision 2026-11-26)**:
- Names use the owning section's terms; a combined name built from them is allowed (for example "Build standard and release pipeline"). Sections 03 to 11 aren't renamed; a real conflict between them is corrected minimally with a decision record.
- A sentence above the catalog states that the baseline (Microsoft 365 E5 plus Microsoft 365 Copilot) applies to every building block; "(needs <plan>)" marks only plans beyond it.
- Where the detail spans sections, the Detail cell links the owning page first, then "also" with short links to the other sections.
- Microsoft Agent 365 is primary in the Control plane (DR-008): "Agent and extension lifecycle and security" holds the Agent 365 registry, and the "Publishing and catalog" and "Agent 365 observability" rows name it in a secondary role.
- Cowork's surfaces are named in "Cowork tasks with approval"; they aren't a building block of their own (R8).
- A rename found later by the name check (T026) is applied to every section 02 page and diagram in the same task (analysis decision 2026-11-26, second pass).
- Every product shown in a section 02 diagram or illustration is named in the product cell of the building block whose owning page uses it: Microsoft Sentinel (Threat protection and incident response), Microsoft Entra Internet Access (Managed devices), and Azure Key Vault with Azure Monitor and Application Insights (Custom integration components) (analysis decision 2026-11-26, fourth pass).

## R4 – Integration paths (FR-010)

**Decision**: 11 integration paths, each with direction, trust boundary crossed, component, and home page. Third-party systems are named by category.

| Path | Direction | Boundary crossed | Component | Home | Status |
|---|---|---|---|---|---|
| Microsoft Graph and Work IQ grounding | Inbound to Copilot | Within the Microsoft 365 service boundary | Data and action plane | 08 integration-patterns | GA; Work IQ API usage-based [S-043] |
| Synced Copilot connectors | External system → Microsoft 365 index | External → tenant | Data and action plane | 06 connectors-and-actions | GA |
| Federated Copilot connectors | Live query to the external system | Tenant → external | Data and action plane | 06 connectors-and-actions | Mixed (verify on page) |
| Vendor-hosted remote MCP servers | Copilot or Cowork → vendor | Microsoft 365 → external vendor | Data and action plane | 08 reference-designs | GA in Cowork; vendor review |
| Organization-hosted MCP servers and custom integration components | Copilot or Cowork → organization's Azure subscription → systems of record | Microsoft 365 → Azure subscription → on-premises or SaaS | Data and action plane | 08 hosting-architecture | Organization's choice of hosting behind the central API gateway |
| API plugins and actions in declarative agents | Agent → API | Microsoft 365 → API host | Extensibility plane | 06 connectors-and-actions | GA |
| Custom-engine agents (Microsoft Foundry, Azure Bot Service) | User ↔ agent hosted by the organization | Microsoft 365 ↔ Azure subscription | Extensibility plane | 08 hosting-architecture | GA; organization owns compliance evidence |
| ITSM tool | Message center and service communications → ITSM; self-service requests ← ITSM | Microsoft 365 ↔ ITSM SaaS | Data and action plane | 08 itsm-integration | Organization's choice |
| Identity integration | Sign-in, Conditional Access, agent identities | Users and devices → Microsoft Entra ID | Control plane | 05 identity-and-access; 08 identity-runbook | GA |
| Third-party agents in Microsoft Agent 365 | Registry sync from other platforms (read-only) | External agent platforms → tenant registry | Control plane | 04 agent-and-extension-lifecycle | Connected platforms core; observability Frontier preview (report B) |
| Measurement data exports | Reports, Viva Insights, cost management, Purview audit, business systems → measurement data store | Microsoft 365 and Azure → the organization's store | Observability | 09 measurement-data-foundation | Mixed APIs; see section 11 automation catalog |

Copilot Studio appears only as a scope label in the "AI outside the platform" boundary (R9).

The worked examples are not repeated: `integrations.md` links the four section 08 worked examples (FR-024).

## R5 – Dependencies (FR-011)

**Decision**: Three dependency tables on `dependencies-and-maturity.md`. Each row names the dependent building block, the prerequisite, the type, and the owning section; no procedures.

**Internal prerequisites**:
- Entra identities and license groups before access.
- A Microsoft 365 Copilot license and a spending policy that selects Cowork before Cowork.
- Audit on and Copilot settings reviewed before Copilot Chat at Foundation.
- Sensitivity labels and oversharing remediation before each rollout wave.
- A registry entry, risk tier, and publishing approval before organization-wide extensions.
- An integration record before admin consent.
- The release pipeline before Medium and High extensions reach waves.
- Auditing on before DSPM for AI and measurement.
- The measurement data foundation before stage gate evidence from Production.
- Agent identity with a sponsor and risk signals before unattended work.

**Microsoft dependencies**:
- Licenses and plans: Microsoft 365 E5 plus Microsoft 365 Copilot; Microsoft Agent 365 stand-alone or in Microsoft 365 E7; Copilot Credits; Azure subscription for pay-as-you-go.
- Feature availability by cloud and region: EU Data Boundary statuses; Cowork in-country storage for 15 geographies [S-105].
- Preview and Frontier status.
- The release cadence, managed by section 11.
- The SLA scope (R7).

**Organizational dependencies**:
- the ITSM tool;
- the organization's Azure subscription and hosting platform;
- HR attributes for measurement;
- business systems for value measurement;
- the identity provider for B2B guests (out of scope: caveat).

## R6 – Trust boundaries and flows (FR-013)

**Decision**: Seven boundaries on `data-identity-security-flows.md` and the poster:

1. User devices and client surfaces.
2. The Microsoft 365 service boundary, with the EU Data Boundary where relevant.
3. The tenant (configuration, identities, policies).
4. The Microsoft-connected services boundary.
5. The organization's Azure subscription.
6. External and vendor-hosted systems.
7. AI outside the platform.

Control families per boundary link section 05: identity and access, data protection, oversharing, agent and extension controls, audit, responsible AI, and residency.

The five reference flows are the User Story 3 samples:
- grounding a Copilot answer;
- a Cowork action with approval;
- a plugin calling a remote MCP server;
- a custom-engine agent hosted on Azure;
- telemetry flowing to measurement.

**Microsoft-connected services, judged not too complex**: the boundary holds three groups, each with its processor role and EU Data Boundary status. A small boundary box with three labeled entries fits the flows diagram and the poster without crossing lines, so it is drawn.

| Service | Processor role | EU Data Boundary | Default and control | Source |
|---|---|---|---|---|
| Anthropic models (Claude) | Microsoft subprocessor; "with Data Retention" variants are independent processing, opt-in | Excluded today; joins starting December 2026; the "apps only" option is removed on 2026-12-09 | On in commercial cloud except EU, EFTA, and UK; AI providers setting | [S-231], [S-238] |
| OpenAI-operated models | Microsoft subprocessor since 2026-07-09; Azure OpenAI models operated by Microsoft are unaffected | Included | On unless set to "No users"; AI providers setting | NEW (OpenAI as a subprocessor) |
| SpaceXAI models (Cowork) | Independent processor; DPA, Product Terms, residency, SLA, and Customer Copyright Commitment don't apply | Not applicable | Opt-in; a new provider stays off until evaluated (section 11, DR-123) | NEW (Connect to SpaceXAI models) |
| Web search grounding (Bing) | Microsoft as controller; query and client IP, no identity | DPA and EU Data Boundary don't apply to generated queries | On unless "Allow web search in Copilot" is disabled | [S-230] (page updated 2026-11-19, URL redirected) |
| Cowork browsing | Not documented by Microsoft; runs in the user's local Edge (analysis decision 2026-11-26, sixth pass) | Not documented | Off by default; "Cowork Browsing" setting | [S-115], [S-221] |

**Section 05 addition (plan decision 2026-11-26)**: `compliance-and-privacy.md` gains OpenAI-operated models and SpaceXAI models in its optional data-handling settings table, with Microsoft's default, processor role, and EU Data Boundary status. SpaceXAI is routed to the section 11 rule that a new provider stays off until evaluated. A decision record captures the change (R15). North Star defaults (analysis decision 2026-11-26): OpenAI-operated models are on, like Anthropic models (DR-060), and turning them off needs a documented reason approved by the AI council; SpaceXAI models stay off until evaluated (DR-123).

**Rationale**: the boundaries match the section 05 compliance diagram and the section 08 hosting design. A reviewer sees every place a prompt leaves the core boundary.

## R7 – Quality attributes (FR-021)

**Decision**: One table on `solution-architecture.md`. For each attribute it states what Microsoft provides, what the organization designs for, and the owning section; it sets no new targets.

| Attribute | What Microsoft provides (verified 2026-11-26) | What the organization designs for | Owning section |
|---|---|---|---|
| Availability | A financially backed SLA covers Microsoft 365 Copilot prompts in the Microsoft 365 Copilot app on Microsoft-hosted models. Copilot Cowork, Microsoft Agent 365, Copilot Chat for unlicensed users, Copilot connectors, Work IQ, and the Copilot APIs have no SLA entry, and preview features are excluded. | Service levels for its own custom integration components by tier | 08 integration-operations |
| Service health and continuity | Incidents in Service health (updated at least hourly), post-incident reports, planned maintenance in Message center; generic platform resilience (redundancy, replication, geo-diverse data centers); requests may be served from other regions under load; no Copilot-specific recovery objectives | Incident triage and containment; ITSM routing of service health | 05 incident-response; 08 itsm-integration |
| Service limits and throttling | Documented limits include declarative agent instructions (8,000 characters), Cowork message size, custom skills, scheduled prompts, MCP tool-call payloads, Copilot connector item size and schema properties, and Retrieval API requests per user per hour. Not documented: Cowork concurrency and run time, Chat API throttling, MCP timeouts in declarative agents, connector index quota. | Design extensions and integrations within limits; asynchronous Cowork credit enforcement | 06 build-standard; 03 spending-policy-patterns |
| Resilience of organization-hosted parts | Microsoft requires HTTPS, TLS 1.2+, and supported transports | Hosting platform, gateway, tier service levels, business-critical classification | 08 hosting-architecture; 08 integration-operations |
| Scale | Agent 365 has 50 tags per organization; spending policies have no documented maximum; Entra agent identity quotas | Waves, federation by business unit, capacity of Copilot Credits | 07 adoption-strategy; 10 federation; 03 credit-budgeting-and-forecasting |

Numbers are cited to their sources on the page: SLA [S-534], service health [S-535], resiliency [S-536], declarative agent instructions [S-139] and plugin truncation [S-537] (implementation correction 2026-11-26), Cowork limits [S-538], connector limits [S-540], Retrieval API [S-340], Agent 365 tags [S-087], and Entra agent identity quotas [S-551] (analysis decision 2026-11-26, third pass). Limits that change often are added to the revalidation checklist (R16).

## R8 – Client surfaces and devices (FR-022)

**Decision**: The "Client surfaces" building block sits in the Microsoft 365 Copilot experience component. Cowork surfaces are named in "Cowork tasks with approval", and "Managed devices" sits in the Control plane.

Facts (report A, verified 2026-11-26):
- Microsoft 365 Copilot and Copilot Chat run in the Microsoft 365 Copilot app on the web, Windows, Mac, iOS, and Android, in Teams, Outlook, Word, Excel, and PowerPoint, and in Edge and Windows.
- A unified Copilot app on Windows is enabled for eligible devices from 2026-12-01.
- Cowork runs on the web, on Windows and macOS desktop, and on iOS and Android, and appears in the Edge new tab page. One page also lists Outlook and Teams (an inconsistency).
- Conditional Access: the Office 365 app group contains the Copilot platform apps, and the Cowork host app must be permitted (DR-061, DR-095).
- Microsoft Copilot for iOS and Android is an Intune app protection app.
- Edge management service policies cover Copilot features.

Configuration stays in section 05 (identity and access) and section 08 (identity and network runbooks).

## R9 – AI outside the platform (FR-023)

**Decision**: An "AI outside the platform" boundary at the edge, with three entries, each linked to the Control plane building block that discovers, governs, or blocks it.

| Entry | Discover, govern, or block with | Status and licensing | Home |
|---|---|---|---|
| Unsanctioned AI apps and sites | Defender for Cloud Apps Generative AI category (unsanctioned apps blocked on Defender for Endpoint devices); Edge for Business inline DLP for unmanaged AI apps; Endpoint DLP paste and upload restrictions; DSPM for AI for other AI apps (Purview browser extension, pay-as-you-go) | GA, with licensing named on the source pages (E5-class) | 05 threat-protection; 05 data-protection |
| Local agents and other AI platforms | Agent 365 Shadow AI (public preview, Frontier; needs Microsoft 365 E5 and Defender for Endpoint); Defender for Endpoint local agent discovery (GA on Windows and macOS) | Preview or GA as labeled | 05 threat-protection |
| Third-party agents | Agent 365 connected platforms (registry sync, read-only); premium insights and Agent Map need Agent 365 or E7 | Registry sync core; observability Frontier preview | 04 agent-and-extension-lifecycle |

Sources: cloud discovery [S-546], Edge DLP [S-547], Endpoint DLP paste restrictions [S-552], DSPM for other AI apps [S-548], Shadow AI [S-544], local agent discovery [S-545], and Agent 365 [S-081] (analysis decision 2026-11-26, third pass).

Copilot Studio appears in this boundary as a scope label only, with no icon. Multi-tenant agent management is not mentioned (single tenant, clarification 2026-11-26).

## R10 – Architecture principles and decisions at a glance (FR-015)

**Decision**: Six platform architecture principles, each linked to the decisions that apply it. Section 01's guiding principles are linked, not restated.

1. **One platform, two experiences**: build extensions, data access, controls, and telemetry once on shared planes (DR-008, DR-087).
2. **Permissions are the boundary**: Copilot and Cowork return only what a user can reach, so oversharing is fixed before each wave (DR-058, DR-062).
3. **Control plane from the first pilot**: Microsoft Entra, Microsoft Purview, and Microsoft Agent 365 govern every component (DR-013, DR-057, DR-117, DR-132).
4. **Reuse before build, and AI prepares while the system approves** (DR-085, DR-087, DR-090).
5. **Off until evaluated, with evidence before scale**: new capabilities, models, and tools wait for evaluation, and stages advance on evidence (DR-037, DR-123, DR-114).
6. **Observable by default**: usage, cost, audit, and quality are measured from the pilot (DR-100).

Principles 1 and 2 were re-mapped after checking the decision text: DR-009 (diagram naming) and DR-086 (platform foundation defaults) don't apply them, while DR-087 (shared hosting platform) and DR-058 (security defaults, including the oversharing closure rule for waves) do (analysis decision 2026-11-26).

**Decisions at a glance**: 19 curated architecture-shaping decisions, grouped by layer. A decision is architecture-shaping when it fixes a component's realizing product, a trust boundary, an integration path, a dependency, or a platform-wide default.

| Layer | Decisions |
|---|---|
| 1 Context | DR-003 Copilot Studio excluded; DR-037 Five maturity stages with evidence gates |
| 2 Logical | DR-008 Agent 365 in the Control plane, its views feeding Observability; DR-069 Publishing to the organization is the only controlled path; DR-068 Catalog of registries plus a governance record; DR-085 Integration pattern catalog and reuse before build |
| 3 Solution | DR-013 Agent 365 as a required control-plane component (amended by DR-117); DR-057 E5 security baseline with E3 fallbacks; DR-086 Single production tenant with Multi-Geo or the EU Data Boundary; DR-087 Shared hosting platform behind a central API gateway; DR-012 Spending policy as access grant and budget; DR-114 Release audiences and Agent 365 licensing by stage |
| 4 Flows | DR-061 and DR-095 Conditional Access on the Office 365 app group and the Cowork host app; DR-060 Optional data-handling settings on with documented controls; DR-123 Off until evaluated; DR-090 AI prepares, the system approves |
| 5 Operations | DR-050 and DR-052 Risk tiers and governance defaults; DR-100 Measurement data foundation; DR-118 Continuous evaluation as its own section |

The list has 19 rows, within 15 to 20; DR-061 and DR-095 share a row, as do DR-050 and DR-052.

## R11 – Program functions (FR-014)

**Decision**: Six program functions on `operations-governance-adoption.md`, each with its owning section, glossary roles, the components it acts on, and the pages it links.

| Program function | Owning section | Roles | Acts on | Pages linked |
|---|---|---|---|---|
| Cost management cycle | 03 | cost owner, finance partner | Users and personas, both experiences, Observability | license-lifecycle, optimization-and-unit-economics, purchasing-and-bundles, credit-budgeting-and-forecasting |
| Operating model and forums | 04 | AI council, platform owner, business-unit governance lead, security and compliance reviewer | All components | all eight section 04 pages |
| Adoption program | 07 | program lead, adoption champion, executive sponsor | Users and personas, both experiences | adoption-strategy, change-management, communication-templates, training-curriculum, support-and-feedback, measuring-adoption |
| Measurement program | 09 | program lead, platform owner | Observability | targets-and-thresholds, value-measurement, reviews-and-actions, measurement-privacy, reporting-views |
| Roadmap and maturity | 10 | AI council, program lead | All components | all eight section 10 pages |
| Continuous evaluation | 11 | platform owner, security and compliance reviewer | All components | all nine section 11 pages |

The traceability view's eighth row, "Adoption and enablement", becomes the "Adoption program" program function. The glossary's architecture components table drops the row, because the "Program function" term covers it. The traceability view's first table keeps exactly the seven components, because the validator accepts only glossary components there, and a second "Program functions" table under its own heading lists all six program functions; the adoption program keeps the current row's products and sources (analysis decisions 2026-11-26, first and second pass).

## R12 – Maturity growth (FR-012)

**Decision**: A building blocks by stage table on `dependencies-and-maturity.md`, taken from the "Pilot groups from" and "Waves or all users from" columns of the section 10 capability unlock table and linking that table. No criteria are restated. The table shows what each stage adds: Foundation, Controlled pilot, and Production introduce building blocks (the catalog's stage column); Scale and Agentic enterprise introduce none and extend existing building blocks and program functions instead (analysis decision 2026-11-26).

| Stage | Building blocks introduced or extended |
|---|---|
| Foundation | Copilot Chat for all employees, client surfaces, models and AI providers, identity and access, managed devices, compliance and privacy (audit on), Copilot settings and release preferences, entitlements and group-based licensing, tenant, environments, and residency, usage reports, audit |
| Controlled pilot | For pilot groups: Microsoft 365 Copilot in apps, agents, Cowork, spending policies, Cowork model templates, connectors, MCP servers, custom integration components, pay-as-you-go billing, publishing and catalog, data protection, oversharing remediation, lifecycle, threat protection, cost management, KPIs |
| Production | The same by wave or for all users; the release pipeline for Medium and High; custom-engine agents; workflows and systems of record; the measurement data foundation (store) |
| Scale | Extends roadmap and maturity (business-unit stages, federation) and continuous evaluation (automation of program tasks, section 11 automation catalog) |
| Agentic enterprise | Extends Identity and access (agent identity), Agent and extension lifecycle and security (sponsor), and Agent 365 observability (risk signals) for unattended work (Agent 365 or Microsoft 365 E7) |

The poster shows the end state (clarification 2026-11-26), with the stage in the catalog and the legend.

## R13 – Diagrams

**Decision**: 16 diagrams, two per page, numbered in reading order: D-02-01 to D-02-16.

| Page | Generic (Mermaid) | Product-specific (`.drawio.svg`, reference style) |
|---|---|---|
| `index.md` | D-02-01 Platform at a glance | D-02-02 Architecture on a page (poster) |
| `context-and-capabilities.md` | D-02-03 Capability context | D-02-04 Capabilities realized by Microsoft products |
| `logical-architecture.md` | D-02-05 Logical architecture | D-02-06 Components and building blocks |
| `solution-architecture.md` | D-02-07 Solution layers | D-02-08 Solution architecture (detailed product view) |
| `integrations.md` | D-02-09 Integration paths | D-02-10 Integration landscape |
| `dependencies-and-maturity.md` | D-02-11 Dependency graph | D-02-12 Building blocks by maturity stage |
| `data-identity-security-flows.md` | D-02-13 Trust boundaries and flows | D-02-14 Security flows in Microsoft products |
| `operations-governance-adoption.md` | D-02-15 Program around the platform | D-02-16 Operations and governance in Microsoft products |

**Formats**:
- Generic diagrams use inline Mermaid (DR-001).
- Product-specific diagrams use `.drawio.svg` with uncompressed XML (DR-002) in the reference style of sections 03 to 11. They are generated with the session-local helper (`gen_reference.py`, not committed).

**The poster (D-02-02)**:
- one color band per component, with the component name as the band title and a light fill that stays distinguishable in grayscale (labels carry the meaning, not color);
- a grid (analysis decision 2026-11-26): the component bands are rows, the seven trust boundaries are titled columns (user devices and client surfaces, Microsoft 365 service boundary, tenant, Microsoft-connected services, the organization's Azure subscription, external and vendor-hosted systems, AI outside the platform), and each building block sits in the cell of its component and boundary;
- the placement of the AI outside the platform entries, which aren't building blocks, and of building blocks that span boundaries is decided while drawing and explained in the Description (analysis decision 2026-11-26, second pass);
- official icons with product names, and labeled neutral shapes where none exist;
- the main integrations and the seven boundaries;
- readable at 16:9 slide size, about 1600 × 900.

The helper is extended locally with a per-group fill color; the extension is not committed.

**Icons**: official sets only, unmodified (report B).
- Available: Microsoft Entra ID, Microsoft Agent 365, Microsoft Intune, Microsoft Sentinel, Microsoft Defender for Cloud, Microsoft Foundry, Azure API Management, Azure Bot Service, Azure Monitor, Cost Management, and generic Microsoft 365 glyphs.
- No official icon exists for: Microsoft 365 Copilot or the Copilot app, Microsoft Purview, Microsoft Defender XDR, Defender for Cloud Apps, Teams, Outlook, Word, Excel, PowerPoint, SharePoint, OneDrive, Microsoft Edge, Viva Insights, Microsoft Graph, and the Microsoft 365 admin center. These are labeled neutral shapes or generic glyphs with the product name.
- The Copilot Studio icon is never used.

**Replaced files**:
- `solution-overview.drawio.svg` is deleted.
- The old ids D-02-01 to D-02-03 are reused with new meanings. The diagram index, the README sentence (D-02-02 is now the poster), and any other reference are updated (FR-003).

**Alternatives considered**: keeping the old D-02-03 id for the poster, rejected so that the ids follow reading order.

**Addition (implementation request 2026-11-26)**: the overview also carries D-02-17, "North Star enterprise architecture" (product-specific, `diagrams/enterprise-architecture.drawio.svg`). It places the eleven North Star sections as numbered cards around the seven components and shows the five maturity stages with their stage gates (DR-137). The id is appended out of reading order so that D-02-01 to D-02-16 stay stable in the pages, the diagram index, and the pull request.

## R14 – AI-generated illustrations (FR-007, SC-012)

**Decision**: Four illustrations, stored in `docs/02-target-architecture/images/` as editable SVG compositions.

| Illustration | Page | Concept |
|---|---|---|
| Hero | `index.md` | One platform, two experiences, on shared planes under one control plane |
| Integrations map | `integrations.md` | The platform reaching business systems, vendors, and the organization's Azure subscription |
| Trust boundaries | `data-identity-security-flows.md` | Nested boundaries from the device to external systems |
| Maturity journey | `dependencies-and-maturity.md` | Five stages, from Foundation to Agentic enterprise |

**Method**:
1. The image tool generates only an icon-free background illustration, with no text, logos, or product marks. Prompts describe abstract shapes and people.
2. The background is scaled to about 1200 pixels wide and embedded as a JPEG data URI in an SVG composition, keeping each SVG at or below about 400 KB (analysis decision 2026-11-26).
3. Official icons are placed on top, unmodified, with product names as SVG text, plus a corner label "Illustrative".
4. Each image has alt text and a caption stating that the diagrams are authoritative.
5. The raw PNG stays in the session folder; the SVG composition is the committed, editable source and also the displayed image, with no separate export (analysis decision 2026-11-26).

**Grayscale check**: render the composition to PNG and view it in grayscale.

**Alternatives considered**:
- Letting the model draw icons: rejected, because it breaks the constitution's icon rule.
- PNG only: rejected, because it isn't editable.
- An exported PNG next to the SVG: rejected, because the SVG already displays on GitHub and a copy doubles the size (analysis decision 2026-11-26).

No more than four are planned. More are added only with a reason recorded here.

## R15 – Cross-section edits and registers

**Decision**:

- `docs/README.md`: section 02 row purpose ("Architecture overview: components and building blocks, solution, integrations, dependencies and maturity, security flows, operations"); the status stays "foundation", like every other row; the sentence naming the product-specific overview diagram points to D-02-02, the poster.
- `docs/contributing.md`:
  - topic lookup rows for the seven section 02 pages;
  - the follow-up row "Component-level reference designs and sizing" resolved and re-pointed to the section 08 reference designs and hosting architecture and the section 03 license and Copilot Credit planning (FR-016);
  - the same-change rule for section 02, under "Ownership and one home per topic" (FR-017; analysis decision 2026-11-26).
- Section overviews 03, 04, 05, 07, 09, and 11 gain a related-sections link to section 02; sections 06, 08, and 10 already have one.
- Section 05: in `compliance-and-privacy.md`, OpenAI-operated models and SpaceXAI models are added to the data-handling settings table, and the recommendation on optional settings, the EU Data Boundary statement, one known-limitations line, and the D-05-18 connected services step are updated; `control-baseline.md` gains two rows, and the section 05 overview's defaults sentence names both providers. DR-060 gets "Amended by: DR-134". This is a minimal factual change (plan decision 2026-11-26; scope set by analysis decision 2026-11-26, second pass).
- Section 01 is not edited, because no component is renamed.
- `docs/12-appendix/`:
  - glossary: "Building block", "Program function", "Microsoft-connected services", "AI outside the platform"; the "Adoption and enablement" row leaves the architecture components table (analysis decision 2026-11-26);
  - traceability: the seven component rows updated with sections 03 to 11, with a link to the section 02 catalog at the end of the Capability cell; a second "Program functions" table with the six program functions replaces the eighth row (analysis decision 2026-11-26, second pass);
  - diagram index: D-02-01 to D-02-16;
  - source register: new ids from S-534 for the new sources below, and refreshed notes for S-230, S-115, S-221, and S-317;
  - decision log:
    - DR-133: section 02 page set, building block catalog, and component names;
    - DR-134: new model providers in section 05 (OpenAI-operated models on, like Anthropic models; SpaceXAI models off until evaluated);
    - DR-135: architecture principles and decisions at a glance;
    - DR-136: AI-generated illustrations method;
  - revalidation checklist: section 02 building block statuses and quality attributes (FR-017).

**New sources** (ids assigned in implementation, from S-534):

| Topic | Source |
|---|---|
| SLA | Service Level Agreement for Microsoft Online Services (WW), 2026-11-17 |
| Service health and continuity | Office 365 platform service description |
| Resiliency | Resiliency and continuity (Service Assurance) |
| Declarative agent limits | Declarative agent architecture |
| Cowork limits | Use Copilot Cowork (implementation correction 2026-11-26) |
| Cowork on mobile | Use Cowork on mobile |
| Copilot connector limits | Manage connections |
| Unified Copilot app | Deploy the unified Microsoft Copilot application |
| Intune app protection | Supported Microsoft Intune apps |
| Edge Copilot policies | Configuring Copilot features (Edge management service) |
| Shadow AI | Understand Shadow AI in Microsoft 365 admin center |
| Local agent discovery | Local AI agent discovery with Microsoft Defender for Endpoint |
| Unsanctioned AI apps | Cloud app discovery overview |
| Edge DLP for AI apps | Learn about Data Loss Prevention for Cloud Apps in Edge for Business |
| DSPM for other AI apps | Use Microsoft Purview to manage data security & compliance for other AI apps |
| OpenAI as a subprocessor | OpenAI as a subprocessor in Microsoft Online Services |
| SpaceXAI | Connect to SpaceXAI models (as an independent processor) |
| Entra agent identity quotas | Microsoft Entra directory service limits (analysis decision 2026-11-26, third pass) |
| Endpoint DLP paste restrictions | Endpoint DLP: restrict paste in browsers (analysis decision 2026-11-26, third pass) |

URLs are in the session research reports A and B.

## R16 – Currency (FR-017, SC-014)

**Decision**: Section 02 joins the section 11 North Star currency process.

- The revalidation checklist gains items for the building block statuses (one item naming each preview or Frontier building block and each one that needs a plan beyond the baseline; analysis decision 2026-11-26), the quality attributes facts (SLA scope, documented limits), the Microsoft-connected services (EU Data Boundary dates), and the icon availability.
- The contributing guide states the same-change rule: any change that adds, renames, or removes a building block, realizing product, or integration path in sections 03 to 11 updates section 02 in the same change.

## Gaps (not documented by Microsoft, verified 2026-11-26)

- Copilot-specific recovery objectives or regional failover.
- Cowork concurrency and maximum task run time.
- Chat API throttling.
- MCP and API plugin timeouts in declarative agents.
- Copilot connector index quota.
- Maximum number of agents in the Agent 365 registry.
- Copilot Chat fair-use limits (Microsoft says it doesn't publish them).
- Where Bing processes web search queries.
- Whether Cowork browsing sends page content to the model, and where inference runs.
- An exact date for Claude entering the EU Data Boundary.
- Official icons for Microsoft 365 Copilot, Purview, Defender XDR, Defender for Cloud Apps, the Microsoft 365 apps, Edge, Viva Insights, Microsoft Graph, and the Microsoft 365 admin center.

## Inconsistencies to state on the pages

- **Product naming**: Learn says "Microsoft Copilot" and "Microsoft Copilot Chat"; the SLA says "Microsoft 365 Copilot app". The glossary names are kept (DR-025, DR-028).
- **Cowork surfaces**: one page lists Outlook and Teams; the Cowork overview doesn't.
- **Claude and the EU Data Boundary**: Microsoft pages give "starting December 2026" and "by the end of 2026", and disagree on the default for new EU tenants (S-231 versus S-238).
- **Cowork browsing status**: the What's new page lists both Frontier and GA entries; the local browser page has no label.
- **SLA scope for Cowork**: excluded only by inference, because the SLA doesn't define "consumptive features" and Cowork is credit-billed.
- **Microsoft 365 icon set**: the Azure icons page links the Microsoft 365 set at a non-archived URL, but the set is archived and retired (S-002).
