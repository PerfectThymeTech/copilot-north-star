# Feature Specification: Governance Operating Model

**Feature Branch**: `003-governance-operating-model`

**Created**: 2026-11-16

**Status**: Draft

**Input**: User description: "In this spec I want you to focus on the governance operating model aspect of implementing Microsoft 365 Copilot and Cowork within the organization. Also cover other platforms like Agent 365 or Purview if they are key for this. Document best practices, strategies, and considerations for establishing and managing a governance operating model for Microsoft 365 Copilot and Cowork within an organization. You are also allowed to completely rewrite the `docs\04-governance\index.md` and redesign all diagrams in this section and even change the design or get additional icons. Consider all other later sections after this one to only contain placeholder content, with the understanding that they will be expanded and refined in subsequent specifications. You can also redesign all existing diagrams in this section to better reflect the governance operating model and its components. Align to the design from previous sections. Consider the 900 word limit to be aspirational to ensure concise and focused documentation of the governance operating model. If you go beyond this limit, ensure that the additional content adds significant value and clarity to the governance framework being described."

## Context

The documentation foundation (spec `001-north-star-docs-foundation`) delivered section `04-governance-operating-model` at a first level of detail: four policy layers, a responsibility allocation, separation of duties, inventory and lifecycle, exceptions, and Microsoft Agent 365 as a required control-plane component. Spec `002-licensing-cost-management` added the cost owner and finance partner roles and introduced the reference-architecture diagram style for section 03. Several topics were deferred to this section from other sections (scope decision rules and risk appetite from 01, certification evidence templates from 06, champion program operating details from 07, support cost allocation from 03), and section 04 itself deferred risk tiers to 06 and the AI council charter to the appendix.

This spec deepens section 04 into practical guidance for establishing and running a governance operating model for Microsoft 365 Copilot and Copilot Cowork, including the Microsoft platforms that enforce governance decisions (Microsoft Agent 365, Microsoft Purview, Microsoft Entra, and the Microsoft 365 admin center). The section's overview page and all of its diagrams may be completely rewritten and redesigned, aligned with the design used in section 03. Sections 05 to 11 are placeholders that later specifications will expand; edits to them stay minimal.

## Clarifications

### Session 2026-11-16

- Q: Which deferred topics pointing into section 04 should this spec resolve? → A: Scope decision rules and risk appetite (from 01), risk-tier definitions (home moves from 06 to 04), AI council charter, cadence, and escalation (home moves from the appendix to 04), and certification criteria per tier; certification evidence templates, champion program details, and support cost allocation stay deferred
- Q: Should the risk tiers reuse the three certification tiers from section 06 or define a new scheme? → A: Define new risk tiers that replace the old certification tiers: Low, Medium, and High, plus a Prohibited category for uses that are not allowed; section 04 is their home, and section 06 and the glossary are updated to use them
- Q: Should the guidance give concrete default values for decision times, deadlines, and review intervals? → A: Yes, labeled "North Star default, adjustable": approval decisions within 5 business days (Low), 10 (Medium), 20 (High); ownerless agents get the platform owner as temporary owner and are resolved within 30 days; exceptions last at most 90 days and lapse automatically if not renewed; recertification every 12 months (Low), 6 months (Medium), 3 months (High)
- Q: Should the hub-and-spoke model add new canonical roles or map bodies onto existing roles? → A: Add one canonical role, "business-unit governance lead" (runs intake, first-line approval of Low-tier requests, and local reviews for a business unit); the central team (Copilot center of excellence) is a governance body staffed by existing roles, not a role
- Q: Should the guidance map governance onto Microsoft's "Copilot Control System" framing? → A: Keep the North Star structure as the backbone and add one compact mapping table from Microsoft's framework to the North Star governance pages, verified on Microsoft Learn at authoring time; if Microsoft no longer uses the framing, record that in the decision log and omit the table. Analysis remediation (2026-11-16): Microsoft renamed the framework "Copilot controls" with the same three pillars, so the table is kept under the new name (FR-008a)
- Q: How is a request assigned to a risk tier when it meets criteria from different tiers? → A: The highest tier triggered by any criterion wins; any Prohibited criterion makes the request Prohibited
- Q: Should the governance forums get default meeting cadences? → A: Yes, labeled "North Star default, adjustable": AI council monthly plus ad hoc for High-tier decisions and escalations; design authority and publishing board every 2 weeks; business-unit governance review monthly; operations review weekly during pilots and monthly in production; quarterly governance review covering recertification, access reviews, and policy updates
- Q: How should third-party and partner agents be governed? → A: Classify them with the same tier criteria, never below Medium; require a vendor review (data handling, permissions, publisher verification, support) before availability; the platform owner decides availability and the security and compliance reviewer approves High-tier agents

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Stand up the governance operating model (Priority: P1)

A program lead and the AI council need to establish who governs Microsoft 365 Copilot and Cowork: the governance bodies, their mandates, the roles and decision rights, how central and business-unit teams share work, and the cadence of governance forums.

**Why this priority**: Without named bodies, decision rights, and a cadence, no policy or control is owned or enforced; everything else depends on this.

**Independent Test**: Using only the operating model guidance, a program lead can draft a governance structure for a large enterprise with named bodies and their mandates, one accountable role per governance activity, a central-versus-federated split of responsibilities, and a forum calendar.

**Acceptance Scenarios**:

1. **Given** an organization with several business units, **When** the reader applies the operating model guidance, **Then** they can choose an operating model (centralized, federated, or hub-and-spoke), explain the choice, and assign responsibilities to central and business-unit roles.
2. **Given** a governance activity (for example approving a plugin for broad publication), **When** the reader consults the responsibility allocation, **Then** they find exactly one accountable role and the forum where the decision is taken.
3. **Given** a new governance forum to set up, **When** the reader consults the guidance, **Then** they find its members by role, cadence, inputs, decisions, and records.

---

### User Story 2 - Define the policy framework and risk tiers (Priority: P1)

The AI council and enterprise architect need a policy framework that states what is allowed, for whom, and under which controls: the policy layers, a policy catalog, the organization's risk appetite, scope decision rules for borderline requests, and risk tiers that scale assurance to impact.

**Why this priority**: Policies and risk tiers turn governance bodies into consistent decisions; without them, approvals are ad hoc and controls are either too heavy or too light.

**Independent Test**: Using only the policy guidance, a reviewer can classify five sample requests (for example a personal skill, a departmental plugin with a read-only connector, a Cowork scenario that sends email, an agent with write access to a business system, and a request involving an out-of-scope product) into a risk tier (Low, Medium, or High) with the required assurance, or reject them as Prohibited or out of scope with a stated rule.

**Acceptance Scenarios**:

1. **Given** a new use case, **When** the reader applies the risk-tier criteria, **Then** they arrive at exactly one tier with its minimum assurance evidence and approver.
2. **Given** a request at the edge of scope, **When** the reader applies the scope decision rules, **Then** they can decide in scope, out of scope, or escalate, with the rule they applied.
3. **Given** the policy catalog, **When** the reader looks up a policy area (acceptable use, data, extensibility, autonomy, cost), **Then** they find the policy layer, owner, enforcing product, and review cadence.

---

### User Story 3 - Govern agents and extensions across their lifecycle (Priority: P2)

A platform owner needs to control which agents, plugins, skills, connectors, and MCP servers are available to whom, keep an accurate inventory with owners, and retire or block assets that are ownerless, unused, or risky, using Microsoft Agent 365 and the Microsoft 365 admin center.

**Why this priority**: Agents and extensions are the fastest-growing governance surface; inventory and ownership are prerequisites for every other control.

**Independent Test**: Using only the lifecycle guidance, a platform owner can describe how a new plugin moves from request to publication, which admin center and Agent 365 controls apply at each step, and how ownerless or unmanaged agents are found and resolved.

**Acceptance Scenarios**:

1. **Given** a request to publish a plugin to a broad audience, **When** the reader follows the lifecycle guidance, **Then** they know the gates, evidence, approver, and the admin center control used to make it available.
2. **Given** an agent with no owner in the agent registry, **When** the reader follows the guidance, **Then** they know the review cadence, who resolves it, and the action (assign owner, block, or remove).
3. **Given** the organization's licensing, **When** the reader consults the guidance, **Then** they know which Agent 365 governance capabilities are included with Microsoft 365 plans and which need Microsoft Agent 365 or Microsoft 365 E7.

---

### User Story 4 - Oversee data governance and compliance for AI (Priority: P2)

The security and compliance reviewer needs a governance view of data risk for Copilot and Cowork: who decides on oversharing remediation, which Microsoft Purview capabilities provide governance evidence (for example data security posture, audit, retention, and policy matches), and how findings flow into governance decisions, without duplicating the control configuration that lives in the security section.

**Why this priority**: Copilot and Cowork surface data the user can already access, so data governance decisions determine the risk of every rollout wave.

**Independent Test**: Using only the data governance guidance, a reviewer can list the Purview evidence sources reviewed per forum, the owner of each remediation decision, and the known gaps for Cowork.

**Acceptance Scenarios**:

1. **Given** an oversharing assessment result, **When** the reader follows the guidance, **Then** they know who decides on remediation, by when relative to the rollout wave, and where the decision is recorded.
2. **Given** a governance forum, **When** the reader consults the guidance, **Then** they find which Purview evidence it reviews and the known coverage gaps for Cowork.

---

### User Story 5 - Run approvals, separation of duties, and exceptions (Priority: P2)

A platform owner and the security and compliance reviewer need repeatable approval workflows per risk tier, enforced separation of duties, and an exception process with owner, rationale, and expiry.

**Why this priority**: Approvals and exceptions are where governance is experienced by makers and business owners; inconsistent handling erodes trust and creates shadow solutions.

**Independent Test**: Using only the approval guidance, a reviewer can trace three sample requests (Low, Medium, and High risk tier) through intake, review, approval, and publication, naming the approver at each step, and handle one exception from request to expiry.

**Acceptance Scenarios**:

1. **Given** a request in a given risk tier, **When** the reader follows the approval workflow, **Then** they find the steps, the evidence, the approvers, and the target decision time.
2. **Given** a maker who would approve their own work, **When** the reader checks the separation of duties rules, **Then** the guidance names the conflict and the alternative approver.
3. **Given** a deviation from policy, **When** the reader uses the exception process, **Then** they record owner, rationale, compensating controls, and expiry, and know who reviews it at expiry.

---

### User Story 6 - Monitor, audit, and continuously improve governance (Priority: P3)

The program lead and AI council need to know whether governance works: governance KPIs, periodic reviews (access, ownership, recertification), audit evidence for stage gates, incident feedback into policy, and a routine to revalidate governance features that change frequently.

**Why this priority**: Important for sustainability; builds on stories 1 to 5.

**Independent Test**: A reviewer can list the governance KPIs with their data sources, the periodic reviews with cadence and owner, and the governance evidence required at each maturity stage gate.

**Acceptance Scenarios**:

1. **Given** a maturity stage gate, **When** the reviewer consults the guidance, **Then** they find the governance evidence required and where it is produced.
2. **Given** an incident or audit finding, **When** the reader follows the guidance, **Then** they know how it feeds back into policy and who decides on the change.
3. **Given** a change in Microsoft governance features, **When** the reader follows the revalidation guidance, **Then** they know which pages and decisions to update.

### Edge Cases

- A business unit wants to run its own governance; the guidance must state which decisions stay central and which can be federated.
- An agent or plugin is ownerless because its owner left the organization; the platform owner becomes temporary owner and resolves it within 30 days (North Star default).
- A maker is also the only reviewer available in a small business unit; separation of duties must still hold through an alternative approver.
- An exception expires without review; it lapses automatically and the control applies again (North Star default, 90-day maximum).
- A request involves an out-of-scope product (for example Copilot Studio); the scope decision rules must route it out of this North Star without designing for it.
- A Purview capability does not yet support Cowork; the guidance must state the gap and the compensating governance control.
- A governance feature is in preview or limited to some clouds; it is labeled with status and date and not used as the only control for a high-risk tier.
- Advanced Agent 365 governance features are not licensed; the guidance must state what the baseline registry still provides and what compensating process applies.
- A third-party or partner agent appears in the registry; it is classified with the same tier criteria but never below Medium, needs a vendor review before availability, and the platform owner decides availability (security and compliance reviewer approves High).
- Governance roles overlap with cost roles (cost owner, finance partner); the guidance must keep one accountable role per activity.

## Requirements *(mandatory)*

### Functional Requirements

**Placement and structure**

- **FR-001**: The guidance MUST deepen the existing section `04-governance-operating-model` by adding pages inside that section folder and linking them from the section page; changes to other sections are limited to the minimal additions required by FR-012 (risk tier names in section 06 and the glossary), FR-020 (measurement KPIs), FR-021 (roadmap stage evidence), FR-022 (appendix registers), FR-023 (resolved or re-pointed deferred entries in sections 01, 06, and the appendix), and links from existing pages, without restructuring them.
- **FR-002**: The section overview page `docs/04-governance-operating-model/index.md` MAY be completely rewritten; the rewritten page MUST remain a stand-alone overview that follows the section-page contract, MUST route readers to every new page through a reading path that states the question each page answers, and MUST keep or re-point the existing deferred entries.
- **FR-003**: All diagrams in section 04 (currently D-04-01 and D-04-02) MAY be redesigned or replaced. Product-specific diagrams MUST use the reference-architecture style introduced in section 03 (white canvas, titled boundary boxes, official icons with product names, numbered steps explained in a Steps list below the diagram). Replaced or renumbered diagram ids MUST be updated everywhere they are referenced.
- **FR-004**: Every page in section 04 MUST carry both a generic and a product-specific diagram and follow the foundation conventions (summary, purpose and audience, key considerations, concise recommendations, security/governance/measurement implications, known limitations with status and verification date, deferred detail, related sections, Microsoft Learn references).
- **FR-005**: Additional official Microsoft icon sets MAY be obtained to improve product-specific diagrams. Every set MUST come from an official Microsoft source, be recorded in the source register with retrieval date and usage terms, be used unmodified, and never be committed; where no official icon exists, the existing fallback rule applies.
- **FR-006**: Pages SHOULD stay within about 400 to 900 words outside diagrams and references. A page MAY exceed 900 words only when the additional content adds significant value; the page MUST then record a short justification, and the documentation checks MUST report such pages as accepted rather than as unexplained warnings.

**Operating model and roles**

- **FR-007**: The guidance MUST describe the governance bodies (at least the AI council, a central Copilot center of excellence staffed by existing roles such as platform owner, program lead, enterprise architect, and security and compliance reviewer, business-unit governance leads, and the security and compliance function), their mandates, members by canonical role, and decision scope. "Business-unit governance lead" MUST be added to the glossary as a canonical role (runs intake, first-line approval of Low-tier requests, and local reviews for a business unit); no other new roles are added.
- **FR-008**: The guidance MUST compare operating model options (centralized, federated, hub-and-spoke) with criteria for choosing, recommend a North Star default, and state which decisions stay central and which can be federated.
- **FR-008a**: The guidance MUST include one compact table mapping Microsoft's Copilot governance framework, "Copilot controls" (formerly "Copilot Control System"; pillars verified on Microsoft Learn at authoring time), to the North Star governance pages; the North Star structure remains the backbone. If Microsoft withdraws the framework, the table is omitted and the decision is recorded in the decision log.
- **FR-009**: The guidance MUST provide one responsibility allocation for governance activities with exactly one accountable role per activity, consistent with the cost responsibility allocation in section 03 and using canonical role names from the glossary.
- **FR-010**: The guidance MUST define the governance forums and cadence with members, inputs, decisions, and records. Cadences are North Star defaults, adjustable: AI council monthly plus ad hoc for High-tier decisions and escalations; design authority and publishing board every 2 weeks; business-unit governance review monthly; operations review weekly during pilots and monthly in production; quarterly governance review covering recertification, access reviews, and policy updates.

**Policy framework and risk**

- **FR-011**: The guidance MUST describe the policy layers and a policy catalog covering at least acceptable use, data access and protection, extensibility (agents, plugins, skills, connectors, MCP servers), autonomy and human approval for Cowork actions, and cost; each policy area MUST name its layer, owner, enforcing Microsoft capability, and review cadence.
- **FR-012**: The guidance MUST define three risk tiers, Low, Medium, and High, plus a Prohibited category for uses that are not allowed, with classification criteria (for example audience size, data sensitivity, write or action capability, external connectivity, autonomy) and, per tier, the minimum assurance evidence, approver, and recertification interval (North Star default, adjustable: 12 months for Low, 6 months for Medium, 3 months for High). Classification is deterministic: the highest tier triggered by any criterion wins, and any Prohibited criterion makes the request Prohibited. These risk tiers replace the foundation's certification tiers (personal, departmental, enterprise or high-impact); section 06 and the glossary MUST be updated to use the new tier names and link to section 04 as their home, and the change MUST be recorded in the decision log.
- **FR-013**: The guidance MUST define a risk appetite statement structure and scope decision rules for borderline products and requests, including how out-of-scope products are handled.

**Agent and extension lifecycle governance**

- **FR-014**: The guidance MUST describe lifecycle governance for agents and extensions (request, review, publish, monitor, recertify, retire) and map each step to the Microsoft 365 admin center and Microsoft Agent 365 controls that enforce it (for example agent registry, availability by publisher and audience, blocking and removal, ownerless and unmanaged agent views), with status and verification date. Third-party and partner agents MUST be classified with the same tier criteria but never below Medium, MUST pass a vendor review (data handling, permissions, publisher verification, support) before availability, and are made available by the platform owner, with the security and compliance reviewer approving High-tier agents. Ownerless agents MUST get the platform owner as temporary owner and be resolved (new owner, block, or removal) within 30 days (North Star default, adjustable).
- **FR-015**: The guidance MUST state which Agent 365 governance capabilities are included with Microsoft 365 plans and which need Microsoft Agent 365 or Microsoft 365 E7, linking to section 03 for licensing rather than restating it, and MUST define compensating processes where advanced capabilities are not licensed.
- **FR-016**: The guidance MUST describe Copilot Cowork-specific governance settings (for example access through spending policies, plugin and skill availability, model and action controls where documented) and who decides on them.

**Data governance and compliance oversight**

- **FR-017**: The guidance MUST describe how data governance decisions for Copilot and Cowork are made and evidenced, including oversharing remediation ownership and timing per rollout wave, and which Microsoft Purview capabilities provide governance evidence; control configuration MUST be linked to the security section rather than restated, and known Cowork gaps MUST be stated with status and date.

**Approvals, separation of duties, and exceptions**

- **FR-018**: The guidance MUST define approval workflows per risk tier (steps, evidence, approvers, target decision time) and separation of duties rules with alternative approvers for small teams. Target decision times MUST be stated as North Star defaults, adjustable: 5 business days (Low), 10 (Medium), 20 (High).
- **FR-019**: The guidance MUST define the exception process (request, assessment, compensating controls, approval, expiry, review, and default outcome at expiry) and use the existing exception template, extending it where needed. North Star default, adjustable: exceptions last at most 90 days and lapse automatically if not renewed, so the control applies again.

**Measurement, maturity, and currency**

- **FR-020**: Governance KPIs introduced by this guidance MUST be defined in, or linked to, the measurement section's KPI table (each KPI has one home), preferring extensions of the existing governance KPI definitions over new KPI ids.
- **FR-021**: The governance evidence required at each maturity stage gate MUST be added to the roadmap section's stage table as a short clause, which remains its single home; the governance guidance MUST explain how to produce each evidence item and link to the roadmap rather than restating gate criteria.
- **FR-022**: The guidance MUST update the appendix registers (glossary, source register, diagram index, decision log, traceability, revalidation checklist, exception template where extended) and record divergences from earlier statements in the decision log.
- **FR-023**: The guidance MUST resolve these deferred topics in section 04: scope decision rules and the risk appetite statement structure (from 01), risk-tier definitions (home moves from 06 to 04), the AI council charter, cadence, and escalation paths (home moves from the appendix to 04), and certification criteria per tier (minimum evidence and approver; section 06 keeps the build lifecycle and links to 04). The deferred entries in sections 01, 04, and 06 MUST be updated to point to the new home. Certification evidence templates (from 06), champion program operating details (from 07), and support cost allocation for extensions (from 03) stay deferred and are re-pointed if their target changes.
- **FR-024**: All product and licensing claims MUST be verified against official Microsoft sources (Microsoft Learn preferred), cited in the source register, and labeled with status and verification date where preview, limited, or changing. Copilot Studio MUST NOT be used as a design basis, and no customer-specific information MUST be included.

### Key Entities

- **Governance body**: A forum or team with a mandate, members by role, decision scope, cadence, inputs, and records (for example AI council, platform team, business-unit governance lead).
- **Operating model option**: Centralized, federated, or hub-and-spoke, with criteria and the decisions kept central or federated.
- **Responsibility assignment**: A governance activity with responsible, accountable, consulted, and informed roles.
- **Policy**: A rule in a policy layer with an owner, enforcing capability, and review cadence.
- **Risk tier**: Low, Medium, or High (or the Prohibited category), with classification criteria, minimum assurance evidence, approver, and recertification interval; replaces the foundation's certification tiers.
- **Lifecycle stage**: A step in the life of an agent or extension with gate, evidence, approver, and enforcing control.
- **Exception**: A recorded deviation with owner, rationale, compensating controls, approval, and expiry.
- **Governance evidence**: Evidence produced for forums and stage gates (for example registry reports, audit samples, access reviews).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A program lead drafts a governance structure (bodies, mandates, operating model choice, forum calendar) for a sample enterprise in under 60 minutes using only the operating model guidance.
- **SC-002**: For ten sample governance activities, a reader finds exactly one accountable role and the deciding forum for each, with 10 of 10 correct.
- **SC-003**: A reviewer classifies at least 9 of 10 sample requests into the intended risk tier, or correctly rejects them as out of scope, within 15 minutes using only the policy and risk guidance.
- **SC-004**: A platform owner traces a plugin from request to publication and an ownerless agent from detection to resolution, naming the control and approver at each step, using only the lifecycle guidance.
- **SC-005**: Each maturity stage in the roadmap stage table has at least one governance evidence item, the governance guidance links to it without restating it, and each governance KPI has exactly one home.
- **SC-006**: 100% of product and licensing claims in section 04 cite an official source with a verification date; 0 unlabeled preview or changing claims remain.
- **SC-007**: 100% of pages in section 04 meet the foundation conventions, carry both diagram tiers in the reference style, pass the documentation validator with 0 failures, and either stay within 900 words or record a justification.
- **SC-008**: A first-time reader finds the right governance page for five sample questions (for example "who approves a plugin", "what risk tier is this", "how do we handle an ownerless agent", "who decides on oversharing remediation", "how do we request an exception") from the section overview in under 5 minutes.
- **SC-009**: The four deferred topics in scope (scope decision rules and risk appetite, risk tiers, AI council charter, certification criteria per tier) are resolved, the remaining deferred topics are re-pointed where needed, and no deferred entry is orphaned.

## Assumptions

- The user's path `docs\04-governance\index.md` refers to the existing section page `docs/04-governance-operating-model/index.md`.
- Audience: AI council, program leads, platform owners, security and compliance reviewers, business owners, business-unit governance leads, enterprise architects, and makers in a large enterprise (role names as in the glossary); "business-unit governance lead" is the only new canonical role.
- Scope is the governance of Microsoft 365 Copilot and Copilot Cowork, including Microsoft Agent 365, Microsoft Purview, Microsoft Entra, and the Microsoft 365 admin center where they enforce governance decisions; Copilot Studio is out of scope except for a scope statement.
- Security control configuration (identity policies, labels, DLP rules) stays in section 05; extension build mechanics stay in section 06; adoption programs stay in section 07; this section owns decision rights, processes, and the governance use of those controls.
- North Star default operating model is hub-and-spoke (a central Copilot center of excellence with business-unit governance leads), presented as a recommendation with alternatives.
- Commercial cloud is assumed; government and sovereign cloud differences are caveats.
- The foundation's conventions, validator, registers, and the reference-architecture diagram style from section 03 are reused; the 900-word target is aspirational for this section (FR-006).
- Governance features change frequently; all facts are verified on the authoring date and revalidated through the revalidation checklist.
