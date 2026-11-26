# Feature Specification: Target Architecture

**Feature Branch**: `011-target-architecture`

**Created**: 2026-11-26

**Status**: Draft

**Input**: User description: "In this spec, I want you to write the target architecture section (`docs/02-target-architecture`). The section should describe the overall architecture for implementing Microsoft 365 Copilot and Cowork within the organization, including key components, integrations, and dependencies. It should summarize the overall architecture and design captured in detail in sections 03 to 11. Generate some visually appealing images or diagrams to illustrate the target architecture, highlighting the key components, integrations, and dependencies for implementing Microsoft 365 Copilot and Cowork within the organization. Don't cover any implementation details that are specific to sections 03 to 11, as this section should provide a high-level overview of the target architecture rather than detailed operational procedures."

## Context

The section folder `docs/02-target-architecture` holds one foundation page, "Target architecture" (status foundation, last reviewed 2026-11-13). It contains:

- the summary "one platform with two experiences";
- seven architecture components, used unchanged in every layer: Users and personas, Microsoft 365 Copilot experience, Copilot Cowork experience, Extensibility plane, Data and action plane, Control plane, and Observability;
- the five layers that constitution Principle III requires: context and capabilities, logical architecture, product-specific solution, data, identity, and security flows, and operations, governance, and adoption;
- three diagrams: D-02-01 Capability context (generic, Mermaid), D-02-02 Logical architecture (generic, Mermaid), and D-02-03 Solution overview (product-specific, `solution-overview.drawio.svg`, in the older style that predates the reference-architecture style of sections 03 to 11);
- five recommendations, known limitations verified 2026-11-13, and one deferred entry: "Component-level reference designs and sizing (deepen in 02-target-architecture)".

The foundation page was written before sections 03 to 11, which are now complete. Each has an overview page and seven to ten pages, and each is the single home of its topic:

| Section | Single home of |
|---|---|
| 03 Licensing and cost | per-user licenses and Copilot Credits, spending policies as access grant and budget, pay-as-you-go billing for Copilot Chat agents, license lifecycle, showback, optimization (no prices) |
| 04 Governance and operating model | hub-and-spoke operating model (AI council, Copilot center of excellence, business-unit governance leads), decision rights and forums, risk tiers, approvals and exceptions, agent and extension lifecycle, policy framework, data governance oversight |
| 05 Security, compliance, and responsible AI | control baseline by layer and tier, identity and agent access, data protection and oversharing remediation, threat protection and incident response, compliance and privacy, responsible AI |
| 06 Extensibility | extension types (skills, plugins, connectors, agents), build standard, connectors and actions, threat model, maker enablement, release pipeline, publishing and catalog, testing and operations |
| 07 Adoption and change management | adoption strategy, personas and scenarios, champions, change management, communication, training, support and feedback, measuring adoption |
| 08 Integration and workflows | integration patterns (Microsoft Graph and Work IQ, Copilot connectors, remote MCP servers, custom integration components on Azure), reference designs, hosting architecture, tenant and environments, network and identity runbooks, ITSM integration, workflow design, integration operations |
| 09 Measurement and KPIs | 16 KPIs in eight dimensions, targets and thresholds, value measurement, data sources and the measurement data foundation, measurement privacy, reporting views, reviews and actions |
| 10 Roadmap and maturity | five maturity stages and their gates, stage criteria, maturity assessment, evidence packs, roadmap planning, capabilities and controls by stage, federation, sustain and revert |
| 11 Continuous evaluation and improvement | change intake, evaluation criteria, pilots and release timing, adoption decisions, quality evaluation of the organization's agents and extensions, model evaluation, automation catalog, detection rule categories, process and currency |

Section 02 is referenced from:

- the README section table and its sentence naming D-02-03 as the product-specific overview diagram;
- the contributing guide's topic lookup ("Component names and architecture layers") and follow-up table (the deferred entry above);
- section 01 (the layered-views principle, the enterprise architect's route, related sections) and the related sections of sections 06, 08, and 10;
- the appendix: the glossary's architecture components table (seven rows), the traceability view (seven rows mapping each component to its capability, Microsoft products, sections, and requirements), the diagram index (D-02-03), and decision records that affect section 02.

Several facts on the foundation page date from 2026-11-13 and have since been refined by sections 03 to 11 or by later decision records (for example Agent 365 licensing in DR-117 and DR-132, pay-as-you-go billing for Copilot Chat agents in section 03, and the Microsoft product naming note).

This feature turns section 02 into the architecture overview home: a high-level, visual summary of the whole target architecture for Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork, covering its key components, integrations, and dependencies across sections 03 to 11, in the five layers, with links to the section that owns each detail. It explains **what** the architecture is made of and **how the parts fit**, not how each part is configured, operated, or governed in detail. Copilot Studio remains out of scope.

## Clarifications

### Session 2026-11-26

- Q: Should section 02 stay a single overview page, or become an overview plus one page per architecture view? → A: An overview plus one page per view: context and capabilities; logical architecture; solution architecture; integrations; dependencies and maturity; data, identity, and security flows; operations, governance, and adoption (about seven pages).
- Q: Should section 02 also include AI-generated illustrative images, given that the constitution requires editable diagram sources and unmodified official icons? → A: Yes, as an addition to the editable diagrams, which stay the authority. AI-generated illustrations are labeled as illustrative and make no product claims. They may show Microsoft product icons where that helps; to keep the constitution's icon rule, the image model generates only the illustration without icons, and the official icons are placed on top unmodified, with product names, in an editable SVG composition.
- Q: Keep the seven components, or revise the component model? → A: Keep the seven components; the parts from sections 03 to 11 appear as named building blocks inside them. (Amended later in this session: the component names may change.)
- Q: How fine-grained should the building blocks inside the seven components be? → A: About 4 to 10 named building blocks per component (about 42 in total), each named after its capability with the realizing product and linked to one owning page, plus six program functions in the operations, governance, and adoption view (operating model and forums, adoption program, measurement program, roadmap and maturity, continuous evaluation, cost management cycle). Coverage rule: every content page of sections 03 to 11 (75 pages) is reachable from section 02 through a building block, a program function, a view page, or the reading path.
- Q: Where should the full building block catalog live? → A: In section 02, one table per component on the view pages, following the convention of the other sections (the KPI catalog in section 09, the automation catalog in section 11, the capability unlock table in section 10). The appendix traceability view stays a compact index: its component rows are updated and link to the section 02 catalog, and its eighth row "Adoption and enablement", which is not one of the seven components, is aligned with the "adoption program" program function.
- Q: Which architecture decisions should section 02 summarize? → A: A curated set of about 15 to 20 architecture-shaping decisions from the 132 decision records, grouped by the five layers, each as one sentence with a link to its decision record (for example one tenant with Multi-Geo or the EU Data Boundary, custom integration components behind a central API gateway, the spending policy as access grant and budget, tools off until evaluated).
- Q: Where should the architecture-on-a-page poster be placed? → A: On the overview page as its product-specific diagram; the solution architecture page carries a more detailed product view that the poster links to, and the README names the poster as the product-specific overview diagram.
- Q: How many AI-generated illustrations should section 02 have, and where? → A: A hero illustration on the overview page plus up to three on the view pages where a concept benefits from a picture (the integrations map, the trust boundaries, and the maturity journey), about four in total; more may be added on other pages when there is a good reason, recorded in the plan.
- Q: Which state should the target architecture diagrams show: the full North Star end state, or only what is generally available today? → A: The full end state (the Agentic enterprise stage); every building block is labeled with its status and the maturity stage that introduces it in the building block catalog and the diagram legends, and preview or Frontier items are drawn like any other building block, with no special line style.
- Q: Which license baseline should the target architecture assume when it names the products that realize each building block? → A: Microsoft 365 E5 plus Microsoft 365 Copilot as the platform baseline, as in section 05, plus Microsoft Agent 365 (stand-alone or in Microsoft 365 E7) for the premium agent controls that the Agentic enterprise stage needs; each building block names its licensing dependency, and E3 fallbacks are linked to sections 03 and 05, not restated.
- Q: How should the trust boundaries view show services that process prompts outside the core Microsoft 365 boundary (AI model providers such as Anthropic, web search grounding, Cowork browsing)? → A: As a separate "Microsoft-connected services" boundary next to the Microsoft 365 service boundary, each flow labeled with its processor role and EU Data Boundary status and linking section 05, provided the diagram stays simple; if it would make the diagram too complex, these services are not drawn and the flows view links section 05 compliance and privacy instead.
- Q: Should section 02 describe the platform's quality attributes (availability, service limits and throttling, resilience, and scale), and if so, how? → A: Yes, as a short quality attributes table on the logical or solution architecture page: for each attribute, what Microsoft provides (with source and status), what the organization designs for (for example its Azure-hosted integration components), and the owning section; no new targets.
- Q: How should section 02 stay current when Microsoft changes a product or sections 03 to 11 change a building block? → A: Section 02 joins the section 11 North Star currency process: the building block statuses and the quality attributes are added to the revalidation checklist, and the contributing guide adds a rule that any change adding, renaming, or removing a building block, realizing product, or integration path in sections 03 to 11 updates section 02 in the same change.
- Q: Should section 02 state its own architecture principles, or only link section 01's guiding principles? → A: Section 02 states about 5 to 7 platform architecture principles, each linked to the decisions that apply them, and links section 01's guiding principles without restating them. Section 01 is not ready: it will be rewritten after sections 02 to 12 are complete, so section 02 does not depend on section 01's current text, and section 01 is not edited in this feature except where a component rename requires it. All current section 02 content is immature and may be completely rewritten.
- Q: Does "rewrite everything in section 02" include the seven component names? → A: Yes. The seven components remain the basis, but their names may change if the plan finds better names; any rename is applied in the same feature to the glossary, the traceability view, the README, and every page and diagram label that uses the name.
- Q: Should the target architecture show where users reach Copilot and Cowork (Microsoft 365 apps, Teams, Outlook, the Microsoft 365 Copilot app, Edge, Windows, and mobile) and the managed devices behind them? → A: Yes. The client surfaces are building blocks of the experience components, and managed devices (Intune compliance, Conditional Access, Edge controls) are a Control plane building block at the device trust boundary; their detail is linked to sections 05 and 08.
- Q: Should the target architecture show the AI tools around the platform that it doesn't provide (unsanctioned AI apps, other AI platforms, third-party agents registered in Microsoft Agent 365)? → A: Yes, as an "AI outside the platform" boundary at the edge of the picture, each linked to the Control plane building block that discovers, governs, or blocks it; vendor-neutral, with Copilot Studio as a scope label only.
- Q: Should every building block get its own glossary entry? → A: No. Only terms the glossary does not define yet are added; existing glossary terms are reused unchanged. The section 02 catalog gives each building block a one-line description and links its glossary term where one exists, so no definition is duplicated.
- Q: Should the target architecture cover organizations that run more than one Microsoft 365 tenant, or assume a single tenant? → A: Single tenant only (one production tenant with Microsoft 365 Multi-Geo or the EU Data Boundary, as in section 08); multiple tenants are not mentioned in section 02. They will be covered later as a separate appendix topic with guidance in a future specification, once there is demand.
- Q: Should section 02 include an end-to-end worked example that follows one realistic scenario through all the architecture views? → A: No. Section 02 includes no worked example of its own; it links the section 08 worked examples, which trace concrete scenarios through the integration patterns.
- Q: Microsoft Learn documents two model providers that section 05 doesn't mention (OpenAI-operated models as a Microsoft subprocessor, and SpaceXAI models as an independent processor for Cowork); should section 05 get them now? → A: (plan decision 2026-11-26) Yes, as a minimal factual addition to section 05 compliance and privacy (Microsoft's default, processor role, and EU Data Boundary status; SpaceXAI routed to the section 11 rule that a new provider stays off until evaluated), recorded in a decision record; section 02 shows both in the Microsoft-connected services boundary.
- Q: Microsoft Learn now names the product "Microsoft Copilot"; should any component be renamed? → A: (plan decision 2026-11-26) No. All seven component names stay; the Learn naming change remains a dated note (DR-025, DR-028).
- Q: The glossary's architecture components table and the traceability view have an eighth row, "Adoption and enablement"; how is it handled? → A: It becomes the "adoption program" program function: it is removed from the glossary's architecture components table (the "Program function" term covers it), and its traceability row is renamed "Adoption program" and marked as a program function, with the view's introduction updated; DR-133 records the change (analysis decision 2026-11-26). (Amended in the second analysis pass: the program functions get their own traceability table.)
- Q: What North Star default applies to OpenAI-operated models in the section 05 data-handling settings table? → A: On, like Anthropic models (DR-060): they are a Microsoft subprocessor under the DPA, inside the EU Data Boundary, and turning them off needs a documented reason approved by the AI council. SpaceXAI models stay off until evaluated (DR-123). DR-134 records both (analysis decision 2026-11-26).
- Q: How does the architecture-on-a-page poster combine the component color bands with the seven trust boundaries? → A: As a grid: the component color bands are rows, the trust boundaries are titled columns (user devices and client surfaces, Microsoft 365 service boundary, tenant, Microsoft-connected services, the organization's Azure subscription, external and vendor-hosted systems, AI outside the platform), and each building block sits in the cell of its component and boundary (analysis decision 2026-11-26).
- Q: The catalog introduces no building block at Scale or Agentic enterprise; how does the maturity view show those stages? → A: The maturity view shows what each stage adds. Foundation, Controlled pilot, and Production name the building blocks they introduce; Scale and Agentic enterprise name the building blocks and program functions they extend (for example unattended work through Identity and access, Agent and extension lifecycle and security, and Agent 365 observability; federation through roadmap and maturity; automation through continuous evaluation). The catalog's stage column keeps the stage that introduces each building block (analysis decision 2026-11-26).
- Q: Which decision records apply the first two platform principles? → A: "One platform, two experiences" links DR-008 and DR-087; "Permissions are the boundary" links DR-058 and DR-062. Every principle's records are checked against the decision text before linking (analysis decision 2026-11-26).
- Q: Microsoft Agent 365 realizes building blocks in three components; which is primary? → A: The Control plane (DR-008): "Agent and extension lifecycle and security" holds the Agent 365 registry, and the "Publishing and catalog" and "Agent 365 observability" rows name Agent 365 in a secondary role (analysis decision 2026-11-26).
- Q: How does the catalog name the other sections when a building block's detail spans several? → A: The Detail cell links the owning page first, then "also" with short links to the other sections, only where the detail really spans sections (analysis decision 2026-11-26).
- Q: How are the building block names reconciled with sections 03 to 11? → A: Section 02 uses the owning section's terms; a combined name built from those terms is allowed (for example "Build standard and release pipeline"). Sections 03 to 11 aren't renamed; only a real conflict, where two sections name the same thing differently, is corrected minimally with a decision record (analysis decision 2026-11-26).
- Q: How are the illustrations stored, and how large may they be? → A: Each SVG composition is both the editable source and the displayed image, with no separate export. The background is scaled to about 1200 pixels wide and embedded as JPEG, keeping each SVG at or below about 400 KB (analysis decision 2026-11-26).
- Q: How does the catalog name each building block's licensing dependency? → A: A sentence above the catalog states that the baseline (Microsoft 365 E5 plus Microsoft 365 Copilot) applies to every building block, and "(needs <plan>)" in the product cell marks only the plans beyond it (analysis decision 2026-11-26).
- Q: How many decisions does the decisions-at-a-glance table hold? → A: 19 rows, within the 15 to 20 range (analysis decision 2026-11-26).
- Q: Are Cowork's client surfaces a building block of their own? → A: No. "Client surfaces" is a building block of the Microsoft 365 Copilot experience; Cowork's surfaces are named in its "Cowork tasks with approval" building block (analysis decision 2026-11-26).
- Q: How does the revalidation checklist cover the building block statuses? → A: With one item that names each preview or Frontier building block and each building block that needs a plan beyond the baseline; generally available building blocks are covered by re-checking the catalog's status column (analysis decision 2026-11-26).
- Q: Where in the contributing guide does the section 02 same-change rule go? → A: Under "Ownership and one home per topic" (analysis decision 2026-11-26).
- Q: The validator accepts only glossary components in the traceability view's first table; where do the program functions go? → A: The first table keeps exactly the seven components. A second "Program functions" table under its own heading lists all six program functions with capability, products, sections, and a link to the section 02 operations page; the adoption program keeps the current row's products and sources. No validator change (analysis decision 2026-11-26, second pass).
- Q: Which section 05 statements change with the new model provider defaults? → A: The minimal consistent set: the two rows in the compliance and privacy settings table, its recommendation on optional settings, its EU Data Boundary statement, a known limitation, the D-05-18 step on connected services, two rows in the control baseline, and the section 05 overview's defaults sentence. DR-060 is marked as amended by DR-134 (analysis decision 2026-11-26, second pass).
- Q: Where does the traceability view link the section 02 catalog? → A: At the end of each row's Capability cell; the Component, Sections, and Requirements cells keep the plain values the validator checks (analysis decision 2026-11-26, second pass).
- Q: Where does the poster grid place the AI outside the platform entries and the building blocks that span boundaries? → A: The placement is decided while drawing the poster and explained in its Description (analysis decision 2026-11-26, second pass).
- Q: How is a building block rename found by the name check applied? → A: In the same task, on every section 02 page and in every section 02 diagram label (analysis decision 2026-11-26, second pass).
- Q: How are the Cowork in-country storage, service limit, and AI outside the platform facts cited? → A: Cowork in-country storage cites the data residency source that section 05 uses; the Retrieval API and Agent 365 tag limits cite their registered sources; two new sources are registered for the Microsoft Entra directory service limits and the Endpoint DLP paste restrictions; the two new model provider sources are registered as used in sections 02 and 05 (analysis decision 2026-11-26, third pass).
- Q: Which decision tags must never be copied into pages? → A: "decided …", "plan decision …", and "analysis decision …"; the final check searches the pages for all three (analysis decision 2026-11-26, third pass).
- Q: How does the overview route readers to sections 03 to 11? → A: With a "Where the detail lives" table of nine reader questions, one per section, like the reading path for the section 02 pages (analysis decision 2026-11-26, third pass).
- Q: Which tool prepares the illustration backgrounds? → A: Pillow, installed from the PyPI mirror, scales each background and saves it as JPEG (analysis decision 2026-11-26, third pass).
- Q: Some section 02 pictures show products that no building block names (Microsoft Sentinel, Microsoft Entra Internet Access, Azure Key Vault, Azure Monitor and Application Insights); how is this resolved? → A: The catalog names them: Microsoft Sentinel under "Threat protection and incident response", Microsoft Entra Internet Access under "Managed devices", and Azure Key Vault and Azure Monitor with Application Insights under "Custom integration components". Every product shown in a section 02 diagram or illustration is named in the product cell of the building block whose owning page uses it (analysis decision 2026-11-26, fourth pass).
- Q: How are the Microsoft-connected services described, given that their processor roles differ? → A: As services that process prompts outside the core Microsoft 365 service boundary, each with its documented processor role (Microsoft subprocessor, independent processor, or Microsoft as controller) and EU Data Boundary status; no text says they all work under their own terms (analysis decision 2026-11-26, fifth pass). (Amended in the sixth analysis pass: the role is given as Microsoft documents it, which includes "not documented".)
- Q: Microsoft documents no processor role for Cowork browsing; how does the definition cover it? → A: Each service has its processor role as Microsoft documents it: Microsoft subprocessor, independent processor, Microsoft as controller, or not documented; Cowork browsing is shown as not documented (analysis decision 2026-11-26, sixth pass).
- Q: (Implementation request 2026-11-26) The section lacks one overarching enterprise architecture picture that places the North Star sections around the platform; where does it go, and what does it show? → A: A second product-specific diagram on the overview, D-02-17 "North Star enterprise architecture": sections 01 to 06 down the left and 07 to 11 down the right as numbered cards, the seven components with their main building blocks in the middle (Observability as a column), and the five maturity stages with their stage gates along the bottom. It uses the catalog's building block names, the section titles, and the North Star stage names, official icons or labeled neutral shapes, and restates no detail from sections 03 to 11. Its id is appended so the existing ids stay stable.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Understand the whole platform at a glance (Priority: P1)

An enterprise architect, an executive sponsor, or a new platform owner needs to understand the complete target architecture without reading nine sections. From section 02 they see the components, the building blocks inside each component, the Microsoft products that realize them, how a request flows through the platform, and which section holds each part's detail.

**Why this priority**: Section 02 is the entry point for every architecture conversation; without a current overview, readers must reconstruct the design from nine detailed sections.

**Independent Test**: A reader who has not read sections 03 to 11 uses only section 02 to name, for ten sample building blocks, the component they belong to, the Microsoft product that realizes them, and the section that owns their detail.

**Acceptance Scenarios**:

1. **Given** a reader new to the program, **When** they read the section 02 overview, **Then** they can name the architecture components, state what each is for, and name the main Microsoft products that realize each one.
2. **Given** a building block named in sections 03 to 11 (for example spending policies, the Agent 365 registry, Work IQ, Purview data loss prevention, the ITSM integration, or the measurement data foundation), **When** the reader looks it up in section 02, **Then** they find its component, its layer, and a link to the section that owns its detail.
3. **Given** the overview diagram, **When** the reader follows a user request, **Then** they can trace it from the user through an experience, grounding and actions, and the controls that apply, to the telemetry it produces.
4. **Given** a reader asking why the architecture is shaped this way, **When** they read the architecture principles and decisions summary, **Then** each principle or decision has a one-sentence statement and a link to its decision record or owning section.

---

### User Story 2 - Trace integrations and dependencies (Priority: P1)

An enterprise architect or integration designer plans a new capability and needs to see how the platform connects to organizational and external systems and what must be in place first. Section 02 shows every integration path by category, the trust boundary it crosses, and the dependencies between building blocks, on Microsoft, and on organizational systems.

**Why this priority**: The user asked explicitly for integrations and dependencies; they decide sequencing and risk for every new capability.

**Independent Test**: For a sample capability (a Cowork plugin that writes to a line-of-business system through a remote MCP server), a reader lists the components it touches, the integration paths and trust boundaries it crosses, its prerequisites, and the sections to consult, using only section 02.

**Acceptance Scenarios**:

1. **Given** the integration view, **When** the reader looks for how Copilot or Cowork reaches a business system, **Then** they see each integration category with its direction, the trust boundary it crosses, the component it belongs to, and a link to section 08.
2. **Given** the dependency view, **When** the reader checks what must exist before a building block can be used, **Then** they see its prerequisites (for example identities and licenses before access, oversharing remediation before broad rollout, registry and approval before organization-wide extensions) with links to the owning sections.
3. **Given** a dependency on Microsoft (a license, a service, a preview feature, or the release cadence), **When** the reader looks at it, **Then** its status is labeled with a verification date and the section that manages it is linked.

---

### User Story 3 - Review trust boundaries and security flows end to end (Priority: P1)

A security and compliance reviewer needs one end-to-end view of how data, identity, and actions flow across trust boundaries (the Microsoft 365 service boundary, the tenant, the organization's Azure subscription, external systems, and user devices) and where identity, data protection, audit, agent controls, and responsible AI apply, without the control detail.

**Why this priority**: Constitution Principle IV makes security, governance, and compliance a precondition; reviewers need the whole picture before they approve any stage.

**Independent Test**: For five sample flows (grounding a Copilot answer, a Cowork action with approval, a plugin calling a remote MCP server, a custom-engine agent hosted on Azure, and telemetry flowing to measurement), a reviewer names the trust boundaries crossed and the control families applied, each with a link to section 05.

**Acceptance Scenarios**:

1. **Given** the flows view, **When** the reviewer follows a flow, **Then** each trust boundary crossing is shown and the control families that apply there are named with a link to their section 05 page.
2. **Given** a flow that leaves the Microsoft 365 service boundary, **When** the reviewer checks it, **Then** the data residency and processing implications are stated with status and a link to the owning section.

---

### User Story 4 - Keep the architecture consistent across sections (Priority: P2)

The enterprise architect and section authors use section 02 as the consistency anchor: component and building block names, layers, and diagram identifiers match across section 02, sections 03 to 11, the glossary, the traceability view, and the diagram index. A new component or building block is added in section 02 first.

**Why this priority**: Constitution Principle III requires identical names across layers; drift makes impact analysis impossible.

**Independent Test**: Compare the component and building block names in section 02 with the glossary, the traceability view, and the section 03 to 11 overview pages; no conflicting names remain.

**Acceptance Scenarios**:

1. **Given** a component name, **When** it appears in section 02, the glossary, the traceability view, or a section 03 to 11 diagram, **Then** the name is identical.
2. **Given** a reader in any section 03 to 11 overview, **When** they want the architecture context, **Then** a related-sections link takes them to section 02.

---

### User Story 5 - See how the architecture grows through maturity stages (Priority: P2)

A program lead or the AI council needs to see which components and building blocks the organization introduces at each maturity stage, and how the program (governance, adoption, measurement, roadmap, continuous evaluation, cost management) wraps the platform, without restating stage criteria or procedures.

**Why this priority**: The architecture is delivered in phases (Principle V); readers need the target and the path to it in one view.

**Independent Test**: For each of the five maturity stages, a reader names the building blocks it introduces or extends and follows a link to section 10 for the criteria.

**Acceptance Scenarios**:

1. **Given** the maturity view, **When** the reader selects a stage, **Then** they see the building blocks introduced or extended by that stage and a link to the section 10 capability unlock table.
2. **Given** the operations, governance, and adoption layer, **When** the reader looks at it, **Then** they see which program function (sections 03, 04, 07, 09, 10, 11) acts on which component, with links, and no restated thresholds or procedures.

---

### User Story 6 - Present the architecture to stakeholders (Priority: P3)

The enterprise architect or program lead uses section 02 diagrams in steering committee and design authority meetings. Each diagram must be visually clear, self-explanatory (title, legend, caption), legible in grayscale, and usable on its own.

**Why this priority**: The user asked for visually appealing diagrams; reuse in presentations multiplies the value of the overview.

**Independent Test**: Show the architecture-on-a-page diagram alone to a stakeholder who has not read the documentation; they can explain the platform's main parts and flows in three sentences.

**Acceptance Scenarios**:

1. **Given** any section 02 diagram, **When** it is viewed on its own, **Then** its title, legend, and caption explain what it shows and which decision it supports.
2. **Given** a grayscale print, **When** the diagram is read, **Then** all labels, boundaries, and flows remain distinguishable.

---

### Edge Cases

- A product realizes more than one component (for example Microsoft Agent 365 supports both the Control plane and Observability): it is shown in its primary component and its secondary role is named. Microsoft Agent 365 is primary in the Control plane (DR-008), with secondary roles in the Extensibility plane and Observability (analysis decision 2026-11-26).
- A building block's detail spans several sections (for example spending policies in sections 03, 04, and 05): section 02 links the single home and names the others. In the catalog, the Detail cell links the owning page first, then "also" with short links to the other sections (analysis decision 2026-11-26).
- A capability is in preview or Frontier: it is labeled with status and verification date in the building block catalog, the text, and the diagram legend, and drawn like any other building block.
- Microsoft documentation shows Copilot Studio in the agent platform: it appears only as a scope label in the "AI outside the platform" boundary, with no icon and no design role.
- A Microsoft product has no official icon: a labeled neutral shape is used.
- The organization lacks a license tier the architecture assumes (for example Microsoft 365 E5 or Agent 365): the dependency view names the licensing dependency and links the fallback in sections 03 and 05.
- Summarizing sections 03 to 11 reveals an inconsistency between them: it is reported, corrected minimally in the owning section with a decision record, or flagged as a follow-up.
- Microsoft renames a product: names follow the glossary and official names, with the naming note dated.
- Government and sovereign clouds: caveats only.
- A reader wants component sizing or a reference design for one system category: section 02 links section 08 (reference designs, hosting) and section 03 (license and credit planning) instead of restating them.

## Requirements *(mandatory)*

### Functional Requirements

**Scope, structure, and conventions**

- **FR-001**: The guidance MUST deepen the existing section folder `docs/02-target-architecture` and link every new page from the section page. Section structure (decided 2026-11-26): the overview page plus one page per architecture view:
  - context and capabilities;
  - logical architecture;
  - solution architecture;
  - integrations;
  - dependencies and maturity;
  - data, identity, and security flows;
  - operations, governance, and adoption.

  Changes to other sections are limited to:
  - resolved or re-pointed deferred entries (FR-016);
  - a related-sections link to section 02 in each section 03 to 11 overview that lacks one;
  - the README section table row and its sentence naming the product-specific overview diagram, and the contributing guide's topic lookup, follow-up table, and the section 02 same-change rule (FR-017);
  - the appendix registers named in FR-017;
  - component renames (FR-008) applied to the glossary, the traceability view, the README, and every page and diagram label that uses the name, including section 01 only where a renamed component appears (section 01 is otherwise not edited, because it will be rewritten after sections 02 to 12);
  - the section 05 additions for the two new model providers and their North Star defaults: the compliance and privacy page, the control baseline, and the section 05 overview's defaults sentence (plan decision 2026-11-26; analysis decision 2026-11-26, second pass);
  - minimal factual or naming corrections found while summarizing, recorded in the decision log, without restructuring.

  Sections 03 to 11 stay the single homes of their topics. Section 02 restates none of their implementation detail: no configuration steps, thresholds, targets, decision rights, risk tier rules, stage criteria, KPI definitions, prices, or procedures.
- **FR-002**: The section overview page `docs/02-target-architecture/index.md` MAY be completely rewritten; all current section 02 content (text, recommendations, diagrams, known limitations) is treated as immature and MAY be replaced (decided 2026-11-26). It MUST remain a stand-alone overview that follows the section-page contract and routes readers to every section 02 page and to sections 03 to 11 through a reading path that states the question each destination answers. The folder name and the title "Target architecture" stay.
- **FR-003**: All diagrams in section 02 (D-02-01, D-02-02, and D-02-03 `solution-overview.drawio.svg`) MAY be redesigned or replaced. Product-specific diagrams MUST use the reference-architecture style of sections 03 to 11: white canvas, titled boundary boxes, official icons with product names beneath, and numbered steps explained in a Steps list. Replaced or renumbered diagram ids MUST be updated everywhere they are referenced (README, diagram index, other pages).
- **FR-004**: Every page in section 02 MUST carry both a generic and a product-specific diagram and follow the foundation conventions: summary; purpose and audience; key considerations; concise recommendations; security, governance, and measurement implications; known limitations with status and verification date; deferred detail; related sections; Microsoft Learn references.
- **FR-005**: Additional official Microsoft icon sets MAY be obtained. Every set MUST come from an official Microsoft source, be recorded in the source register, be used unmodified, and never be committed. Where no official icon exists, a labeled neutral shape is used. Copilot Studio icons MUST NOT be used.
- **FR-006**: Pages SHOULD stay within about 400 to 900 words outside diagrams and references; the limit is aspirational. A page MAY exceed 900 words when the additional content adds significant value; it then records a one-sentence `length-justification`.
- **FR-007**: The section MUST be visually rich: it MUST include an "architecture on a page" product-specific diagram that shows all components, their main building blocks with official icons, the main integrations, and the trust boundaries in one view, designed for presentation use (clear grouping, consistent color bands per component that stay legible in grayscale, readable at slide size; the component bands are rows and the trust boundaries are titled columns, so each building block sits in the cell of its component and boundary, analysis decision 2026-11-26). Placement (decided 2026-11-26): the poster is the product-specific diagram of the overview page; the solution architecture page carries a more detailed product view, and the README names the poster as the product-specific overview diagram. Illustrations (decided 2026-11-26): the section adds AI-generated illustrations in addition to, never instead of, the editable diagrams: a hero illustration on the overview page plus up to three on the view pages where a concept benefits from a picture (the integrations map, the trust boundaries, and the maturity journey), about four in total; more MAY be added on other pages when there is a good reason, recorded in the plan. Each illustration:
  - is labeled "illustrative" and makes no product, licensing, or status claim that the text and diagrams do not make;
  - may show Microsoft product icons where they help recognition, but the image model never draws an icon: it generates only the background illustration, and official icons from the registered icon sets are placed on top unmodified, with product names, in an editable SVG composition that is also the displayed image, with no separate export; the background is embedded as a JPEG about 1200 pixels wide, keeping each SVG at or below about 400 KB (analysis decision 2026-11-26);
  - has alt text or a text description, stays legible in grayscale, and contains no Copilot Studio icon, customer data, or tenant identifier.

**Architecture content**

- **FR-008**: The guidance MUST define the architecture's component model and, for each component, in a building block catalog that lives in section 02 as one table per component (decided 2026-11-26), its building blocks drawn from sections 03 to 11, the Microsoft product or capability that realizes each building block, its status and licensing dependency (named, not priced, linking section 03; the baseline is stated once above the catalog, and each building block names only the plans it needs beyond it, analysis decision 2026-11-26), and the section that owns its detail. License baseline (decided 2026-11-26): Microsoft 365 E5 plus Microsoft 365 Copilot, as in section 05, plus Microsoft Agent 365 (stand-alone or in Microsoft 365 E7) for the premium agent controls the Agentic enterprise stage needs; E3 fallbacks are linked to sections 03 and 05, not restated. Component model (decided 2026-11-26): the seven components (currently Users and personas, Microsoft 365 Copilot experience, Copilot Cowork experience, Extensibility plane, Data and action plane, Control plane, Observability) remain the basis; their names may change if the plan finds better names, and any rename is applied in the same feature to the glossary, the traceability view, the README, and every page and diagram label that uses the name. The parts introduced by sections 03 to 11 (for example Azure-hosted custom integration components, the measurement data foundation, or the governance forums) appear as named building blocks inside these components or, for program functions, in the operations, governance, and adoption layer. Glossary (decided 2026-11-26): only building block and program function terms the glossary does not define yet are added; existing glossary terms are reused unchanged, and each catalog row gives a one-line description and links the glossary term where one exists, so no definition is duplicated. Granularity (decided 2026-11-26): about 4 to 10 building blocks per component, about 42 in total, each named after its capability with the realizing product, and each linked to one owning page in sections 03 to 11.
- **FR-009**: The guidance MUST present the architecture in the five layers of Principle III, reusing the same component and building block names in every layer and diagram:
  1. context and business capabilities;
  2. logical architecture: components, responsibilities, and trust boundaries;
  3. physical and solution architecture: Microsoft products, licensing tiers by name, the single production tenant, regions and data residency, and integration;
  4. data, identity, and security flows;
  5. operations, governance, and adoption.

  Depicted state (decided 2026-11-26): every view and diagram shows the full end state, the Agentic enterprise stage of section 10. Each building block's status (generally available, preview, Frontier) with its verification date and the maturity stage that introduces it are given in the building block catalog and the diagram legends; preview and Frontier building blocks are drawn like any other building block.
- **FR-010**: The guidance MUST describe every integration path between the platform and organizational or external systems, by category, with its direction, the trust boundary it crosses, the component it belongs to, and a link to its home section: Microsoft Graph and Work IQ grounding; Copilot connectors; remote MCP servers (vendor-hosted and organization-hosted); API plugins; custom integration components and custom-engine agents hosted on Azure; Microsoft Foundry for custom-engine agents; the ITSM tool; identity integration through Microsoft Entra; third-party agents registered in Microsoft Agent 365; and the measurement data exports (Microsoft 365 admin center reports, Viva Insights, cost management, Purview audit, business systems). Third-party systems MUST be named by category, vendor-neutral.
- **FR-011**: The guidance MUST show the architecture's dependencies in a dependency view:
  - prerequisites between building blocks (for example Microsoft Entra identities and group-based licensing before access; a Microsoft 365 Copilot license and a spending policy before Cowork; sensitivity labels and oversharing remediation before broad rollout; registry entry and publishing approval before organization-wide extensions; auditing on before data security posture management and measurement; the measurement data foundation before stage gate evidence);
  - dependencies on Microsoft: licenses and plans, service and feature availability by cloud and region, preview status, and the release cadence that section 11 manages;
  - dependencies on organizational systems: the ITSM tool, the organization's Azure subscription, HR attributes for measurement, and business systems for value measurement.

  Each dependency names its owning section; none restates the procedure.
- **FR-012**: The guidance MUST show how the architecture grows through the five section 10 maturity stages: which components and building blocks each stage introduces or extends (Scale and Agentic enterprise extend existing building blocks and program functions; analysis decision 2026-11-26), linking the section 10 capability unlock table, without restating stage criteria or gate evidence.
- **FR-013**: The guidance MUST show the trust boundaries (the Microsoft 365 service boundary including the EU Data Boundary where relevant, a "Microsoft-connected services" boundary for services that process prompts outside the core boundary (AI model providers such as Anthropic, web search grounding, Cowork browsing), each flow labeled with its processor role and EU Data Boundary status (decided 2026-11-26; if this makes the diagram too complex, the boundary is not drawn and the flows view links section 05 compliance and privacy instead), the tenant, the organization's Azure subscription, external and vendor-hosted systems, and user devices) and, at each boundary, the control families that apply (identity and access with Zero Trust and least privilege, data protection and classification, oversharing and permissions hygiene, agent and extension controls, audit, responsible AI, data residency), each linking its section 05 page. Control configuration stays in section 05.
- **FR-014**: The guidance MUST show the program around the platform in the operations, governance, and adoption layer as six program functions (decided 2026-11-26): the cost management cycle (section 03), the operating model and forums (section 04), the adoption program (section 07), the measurement program (section 09), roadmap and maturity (section 10), and continuous evaluation (section 11). It shows which program function acts on which component, with their roles from the glossary and links, without thresholds, cadences, or procedures beyond naming them.
- **FR-015**: The guidance MUST state about 5 to 7 platform architecture principles (decided 2026-11-26), each linked to the decisions that apply it, and link section 01's guiding principles without restating them; section 02 does not depend on section 01's current text, which will be rewritten after sections 02 to 12. It MUST also summarize the architecture-shaping decisions across sections 03 to 11 in one place: about 15 to 20 curated decisions (decided 2026-11-26), grouped by the five layers, each with a one-sentence statement and a link to its decision record, without restating the decision record's context and options. A decision is architecture-shaping when it fixes a component's realizing product, a trust boundary, an integration path, a dependency, or a platform-wide default.

**Cross-section integration**

- **FR-016**: The guidance MUST resolve or re-point the deferred entry "Component-level reference designs and sizing (deepen in 02-target-architecture)": component-level reference designs point to the section 08 reference designs and hosting architecture, and sizing points to the section 03 license and Copilot Credit planning; the contributing guide's follow-up table is updated. No deferred entry may be orphaned.
- **FR-017**: The guidance MUST update the appendix registers: the glossary architecture components table (and only the building block terms it does not define yet), the traceability view (decided 2026-11-26: it stays a compact index; each component row reflects sections 03 to 11 and links to the section 02 building block catalog from its Capability cell; the eighth row "Adoption and enablement" leaves the component table and the glossary's architecture components table, and a second "Program functions" table lists all six program functions, the adoption program keeping the current row's products and sources, analysis decisions 2026-11-26, first and second pass), the diagram index (new and changed D-02 ids), the source register, the decision log (a decision record for the section 02 structure and component model, and any divergence from earlier statements), and the revalidation checklist (decided 2026-11-26: items for the building block statuses and the quality attributes, under the section 11 North Star currency process). The contributing guide gains a rule that any change adding, renaming, or removing a building block, realizing product, or integration path in sections 03 to 11 updates section 02 in the same change.
- **FR-018**: Product and licensing claims:
  - All product and licensing claims MUST be verified against official Microsoft sources and cited in the source register.
  - Claims MUST be labeled with status and verification date where preview, limited, or changing.
  - No prices are stated; licensing is named by plan and linked to section 03.

  Scope and confidentiality:
  - Copilot Studio MUST NOT be used as a design basis.
  - No customer-specific information, tenant identifiers, personal data, or secrets may be included; examples use placeholders.
- **FR-019**: While summarizing, the guidance MUST check that component, building block, and product names are consistent across section 02, sections 03 to 11, the glossary, and the traceability view; section 02 uses the owning section's terms (a combined name built from them is allowed), and a real conflict between sections 03 to 11 is corrected minimally with a decision record (analysis decision 2026-11-26).
- **FR-020**: Coverage rule (decided 2026-11-26): every content page of sections 03 to 11 MUST be reachable from section 02 through a building block, a program function, a view page, or the reading path; a coverage check lists any page that is not.
- **FR-021**: Quality attributes (decided 2026-11-26): the guidance MUST include a short quality attributes table on the logical or solution architecture page covering availability, service limits and throttling, resilience, and scale. For each attribute it states what Microsoft provides (with source, status, and verification date), what the organization designs for (for example its Azure-hosted integration components or Copilot Credit capacity), and the owning section (for example section 08 hosting and integration operations, section 03 capacity, section 05 incident response). It sets no new targets or thresholds.
- **FR-022**: Client surfaces and devices (decided 2026-11-26): the guidance MUST show where users reach Copilot and Cowork (Microsoft 365 apps, Teams, Outlook, the Microsoft 365 Copilot app, Edge, Windows, and mobile) as the "Client surfaces" building block of the Microsoft 365 Copilot experience, with Cowork's surfaces named in its "Cowork tasks with approval" building block (analysis decision 2026-11-26), and managed devices (Intune compliance, Conditional Access, Edge controls) as a Control plane building block at the device trust boundary, linking sections 05 and 08 for their configuration and network requirements.
- **FR-023**: AI outside the platform (decided 2026-11-26): the guidance MUST show an "AI outside the platform" boundary at the edge of the architecture with unsanctioned AI apps (shadow AI), other AI platforms the organization may run, and third-party agents registered in Microsoft Agent 365, each linked to the Control plane building block that discovers, governs, or blocks it (for example Defender for Cloud Apps and Edge controls for unsanctioned apps, Agent 365 for third-party agents) and to its owning section 05 or 08 page. These are named by category, vendor-neutral; Copilot Studio appears only as a scope label.
- **FR-024**: Worked examples (decided 2026-11-26): section 02 MUST NOT include a worked example of its own; the integrations view and the overview link the section 08 worked examples for concrete scenarios traced through the architecture.

### Key Entities *(include if feature involves data)*

- **Architecture component**: name (identical in every layer), purpose, layer membership, building blocks, realizing Microsoft products, glossary entry, traceability row.
- **Building block**: name, component, realizing Microsoft product or capability, status and verification date, licensing dependency (named), maturity stage that introduces it, owning section and page.
- **Integration path**: category, source and target, direction, trust boundary crossed, component, protocol family named generically, owning section.
- **Dependency**: dependent building block, prerequisite (building block, Microsoft license or service, or organizational system), type (internal, Microsoft, organizational), status, owning section.
- **Program function**: name, owning section, components it acts on, glossary roles, pages it links.
- **Quality attribute**: name (availability, service limits and throttling, resilience, scale), what Microsoft provides with source and status, what the organization designs for, owning section.
- **Trust boundary**: name, what it contains, control families that apply at it, owning section 05 page.
- **Architecture view**: layer (1 to 5), question it answers, diagrams (generic and product-specific), page.
- **Architecture decision summary**: statement, decision record id, owning section.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A reader new to the program, using only section 02, correctly names the component, the realizing Microsoft product, and the owning section for at least 9 of 10 sample building blocks in under 15 minutes.
- **SC-002**: For the sample capability in User Story 2, a reader lists the components touched, the integration paths and trust boundaries crossed, the prerequisites, and the sections to consult in under 15 minutes.
- **SC-003**: For the five sample flows in User Story 3, a security and compliance reviewer names the trust boundaries crossed and the control families applied, each with the correct section 05 link, in under 20 minutes.
- **SC-004**: 100% of the building blocks named in section 02 link to their owning section, and section 02 restates none of the content homed in sections 03 to 11 (configuration, thresholds, targets, decision rights, stage criteria, KPI definitions, prices, procedures).
- **SC-005**: 100% of component names are identical across section 02, the glossary, the traceability view, and all diagram labels; 0 conflicting component or building block names remain in the section 03 to 11 overview pages; after any component rename, 0 occurrences of a retired component name remain in the documentation outside dated decision records.
- **SC-006**: 100% of product and licensing claims in section 02 cite an official source with a verification date; 0 unlabeled preview or changing claims remain.
- **SC-007**: 100% of section 02 pages meet the foundation conventions, carry both diagram tiers with product-specific diagrams in the reference style, pass the documentation validator with 0 failures, and either stay within 900 words or record a justification.
- **SC-008**: Every section 02 diagram has a title, legend, caption, and text description, stays legible in grayscale, and uses only official, unmodified icons or labeled neutral shapes.
- **SC-009**: The deferred entry pointing to section 02 is resolved or re-pointed, and no deferred entry is orphaned.
- **SC-010**: For each of the five maturity stages, a reader names the building blocks it introduces or extends and reaches the section 10 detail in under 10 minutes.
- **SC-011**: A stakeholder who has not read the documentation explains the platform's main parts and flows in three sentences after viewing the architecture-on-a-page diagram for five minutes.
- **SC-012**: 100% of AI-generated illustrations are labeled illustrative, have alt text, make no claim absent from the text, and show only official, unmodified icons placed on top of the generated image; 0 icons are drawn by the image model.
- **SC-013**: 100% of the 75 content pages of sections 03 to 11 are reachable from section 02; the coverage check lists 0 unreached pages.
- **SC-014**: The revalidation checklist contains items for 100% of the section 02 building block statuses (one item naming each preview or Frontier building block and each building block that needs a plan beyond the baseline; analysis decision 2026-11-26) and quality attributes, and the contributing guide states the same-change rule for section 02.

## Assumptions

- Commercial cloud is assumed; government and sovereign cloud differences are caveats.
- The target architecture assumes a single production tenant (with Microsoft 365 Multi-Geo or the EU Data Boundary, as in section 08); organizations with several tenants are out of scope for this feature and will be covered by a future appendix topic once there is demand (decided 2026-11-26).
- Copilot Studio is out of scope and appears only as a scope statement.
- The folder name `02-target-architecture` and the title "Target architecture" stay.
- The seven architecture components remain the basis; their names may change if the plan finds better names, with the rename applied everywhere in the same feature (decided 2026-11-26).
- Section 01 is not ready and will be rewritten after sections 02 to 12 are complete; section 02 links it but does not depend on its current text (decided 2026-11-26).
- Sections 03 to 11 are complete and remain the single homes of their topics; section 02 summarizes and links, and changes to them are limited to FR-001.
- Glossary roles are used for audiences; the enterprise architect owns the North Star architecture and its consistency, and the platform owner owns the reference architecture configuration.
- Product facts are verified on Microsoft Learn during planning; the researcher's draft in `docs/reference/` is input, not authority.
- Prices are never stated (section 03 rule); licensing is named by plan. The license baseline is Microsoft 365 E5 plus Microsoft 365 Copilot, plus Microsoft Agent 365 for the premium agent controls (decided 2026-11-26).
- No customer data, tenant identifiers, or real dates appear; examples use placeholders or labeled illustrative values.
