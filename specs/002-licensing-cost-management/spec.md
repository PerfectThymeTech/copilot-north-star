# Feature Specification: Licensing and Cost Management

**Feature Branch**: `002-licensing-cost-management`

**Created**: 2026-11-15

**Status**: Draft

**Input**: User description: "In this spec I want you to focus on the licensing and cost management aspects of implementing Microsoft 365 Copilot and Cowork within the organization, including budgeting, subscription planning, cost optimization strategies, and tracking usage to ensure efficient allocation of resources. Document best practices, strategies, and considerations for managing licensing and costs associated with Microsoft 365 Copilot and Cowork within an organization."

**Amendment (2026-11-15)**: User description: "You are also allowed to completely rewrite the `docs\03-licensing-and-cost\index.md` and redesign all diagrams in this section and even change the design or get additional icons."

## Context

The documentation foundation (spec `001-north-star-docs-foundation`) delivered section `03-licensing-and-cost` at a first basic level of detail and deferred three topics to later work: price points and purchase models for credits, a cost forecasting model with per-persona budgets, and a unit economics model for Copilot Credits. This spec deepens that section into practical guidance for licensing and cost management of Microsoft 365 Copilot and Copilot Cowork. The section's overview page and all of its diagrams may be completely rewritten and redesigned; other sections keep their structure.

## Clarifications

### Session 2026-11-15

- Q: Should the guidance include actual list prices or currency figures, or only unit-based models with pointers to official pricing? → A: Unit-based models only; link to official pricing; illustrative numbers clearly labeled as examples
- Q: Which usage-based (Copilot Credit) services should the cost guidance cover beyond Cowork? → A: All Copilot Credit services managed in the Microsoft 365 admin center cost management (Cowork in depth, others at overview level), plus Copilot Chat pay-as-you-go agents as a separate billing method
- Q: How should the cost-specific roles "cost owner" and "finance partner" be handled? → A: Add both as canonical glossary roles and include them in the governance RACI
- Q: Should the license lifecycle guidance recommend specific inactivity thresholds? → A: Yes, defaults: review after 30 days of inactivity, reclaim after 60 days unless the cost owner justifies retention; adjustable per organization
- Q: Should the spending policy patterns recommend specific budget alert thresholds? → A: Yes, alerts at 50%, 75%, and 90% of the monthly policy limit, labeled as a North Star default, not Microsoft guidance
- Q: Should the budgeting guidance ship a reusable forecasting worksheet file, or only describe the method? → A: A Markdown worksheet table in the page plus a link to Microsoft's Copilot Credit Estimator; no separate template files
- Q: Where should the licensing and cost evidence for each maturity stage gate live? → A: In the roadmap section's stage table (home = section 10); the cost pages explain how to produce the evidence and link there
- Q: How deeply should subscription planning cover purchasing channels and agreement types? → A: A short overview of planning considerations per channel (true-up timing, mid-term changes, who can buy credits), pointing to the commercial agreement for terms
- Q: Which visual design direction should the redesigned section 03 diagrams follow? → A: Microsoft reference-architecture style: white canvas, grouped boundary boxes, numbered flow steps explained below the diagram
- Q: Must every new licensing and cost page carry both a generic and a product-specific diagram? → A: Yes, every new page and the rewritten overview carry both tiers
- Analysis remediation (2026-11-15): sections 04–11 are placeholders that later specs expand, so cross-section edits stay minimal. Cost KPIs extend the existing COS-L and COS-O definitions (no new ids). Section 09's unit-economics deferred entry becomes a pointer to section 03. Cost evidence is a short "Cost evidence:" clause in each stage's Exit criteria cell in section 10. Cost owner and finance partner appear as one line under the section 04 responsibility table, with the full cost responsibility allocation in section 03. Persona entitlements use the glossary names "Microsoft 365 Copilot (Premium)". Purchasing channels, bundles, and Microsoft Agent 365 licensing get their own page. Traceability keeps foundation requirement ids (no new components). Role split: business owner owns use-case value and the funding request; cost owner is accountable for budget, spending policies, and reclamation for a scope (often the business owner or a named delegate); finance partner sets the funding approach and reviews forecasts and allocation.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Plan license subscriptions by persona (Priority: P1)

A program lead or platform owner needs to decide who receives a Microsoft 365 Copilot license, who stays on Copilot Chat, which prerequisite licenses are required, how many licenses to buy and when, and how licenses move between people over time (assignment, reclamation, and reassignment).

**Why this priority**: The per-user license is the largest predictable cost line and the gate to work-grounded Copilot and to Cowork; mistakes here waste the most budget.

**Independent Test**: Using only the license planning guidance, a reviewer can classify five sample personas into a license tier with a stated rationale, list the prerequisites for each, and describe when an unused license would be reclaimed.

**Acceptance Scenarios**:

1. **Given** a persona description (role, frequency of use, need for work-data grounding, need for delegated multi-step work), **When** the reader applies the persona-to-license guidance, **Then** they arrive at exactly one recommended entitlement (Copilot Chat, Microsoft 365 Copilot (Premium), or Microsoft 365 Copilot (Premium) plus Cowork access) with a rationale.
2. **Given** a planned rollout wave, **When** the reader consults the subscription planning guidance, **Then** they find how to size license quantities per wave, align purchases with maturity-stage gates, and which commercial terms to validate before committing.
3. **Given** a license assigned to a person who has not used Copilot for 30 days, **When** the reader consults the license lifecycle guidance, **Then** they find the review step, the reclamation step at 60 days unless justified, the reassignment step, and who approves them.

---

### User Story 2 - Budget and forecast Copilot Credits for Cowork (Priority: P1)

A business owner or finance partner needs to build a budget for usage-based Copilot Credits consumed by Cowork and related services, choose a funding approach (prepaid or pay-as-you-go), and forecast spend for pilot, expected, high-volume, and retry-heavy scenarios.

**Why this priority**: Cowork is metered; without a forecast and a funding decision, spend is unpredictable and access may be interrupted mid-month.

**Independent Test**: Using only the budgeting and forecasting guidance, a business owner can produce a monthly credit budget for one department with four scenarios, a chosen funding approach, and per-persona limits.

**Acceptance Scenarios**:

1. **Given** a department with known personas and expected Cowork tasks, **When** the reader follows the forecasting method, **Then** they produce a per-persona monthly credit estimate and a department total for four named scenarios.
2. **Given** a budget, **When** the reader consults the funding guidance, **Then** they can choose between prepaid credits and pay-as-you-go with the stated trade-offs and know which is consumed first.
3. **Given** the forecast, **When** the reader translates it into spending policy limits, **Then** the guidance states the minimum per-user limit required by Microsoft and how to set policy-level limits and alerts.

---

### User Story 3 - Design cost controls and spending policies (Priority: P2)

A platform owner needs repeatable patterns for spending policies that control both access and spend: scoping by security group, per-user and policy limits, alert thresholds, handling overlapping policies, auto-apply of new services, limit-increase requests, and the approval path.

**Why this priority**: A spending policy is an access grant as well as a budget; poorly designed policies either block value or leak access and cost.

**Independent Test**: Using only the cost control guidance, a platform owner can design spending policies for a pilot group and a broad audience, explain who gets access, which limits apply when policies overlap, and who approves a limit increase.

**Acceptance Scenarios**:

1. **Given** two overlapping policies that both select Cowork, **When** the reader applies the guidance, **Then** they correctly state who has access and which limits apply.
2. **Given** a user who reaches their limit, **When** the reader consults the guidance, **Then** they find the request and approval path, the asynchronous enforcement caveat, and how to adjust limits.
3. **Given** a new usage-based service released by Microsoft, **When** the reader consults the guidance, **Then** they know the auto-apply default and the review step before the service can consume credits.

---

### User Story 4 - Track usage and allocate cost (Priority: P2)

A cost owner or program lead needs to track license utilization and credit consumption, attribute cost to business units, capabilities, and processes, and run a monthly showback (and optionally chargeback) review.

**Why this priority**: Efficient allocation depends on knowing who uses what and what it costs; without attribution, optimization and accountability are not possible.

**Independent Test**: Using only the tracking and allocation guidance, a cost owner can name the reports needed, the dimensions to attribute cost by, the review cadence, and the agenda of a monthly cost review.

**Acceptance Scenarios**:

1. **Given** the need to report cost by department, **When** the reader consults the guidance, **Then** they find which consumption dimensions are available (policy, user, group, agent, service, funding source) and how to map them to business units.
2. **Given** a monthly review, **When** the reader follows the guidance, **Then** they find a standard agenda, the inputs, the owners, and the decisions to record.
3. **Given** known gaps in reporting coverage, **When** the reader looks for data sources, **Then** the guidance names the combined sources and states the gaps.

---

### User Story 5 - Optimize licensing and credit spend (Priority: P2)

A program lead needs a recurring optimization playbook: reclaim or reassign underused licenses, right-size credit limits, reduce cost per successful task, retire low-value or duplicate skills, plugins, and agents, and account for external costs of extensions.

**Why this priority**: Optimization turns tracking into savings and keeps value per cost improving as adoption grows.

**Independent Test**: Using only the optimization guidance, a program lead can produce a quarterly optimization review with at least five levers, the signal for each, and the expected action.

**Acceptance Scenarios**:

1. **Given** utilization and consumption data, **When** the reader applies the optimization playbook, **Then** they can identify reclaim, right-size, and retire candidates with a stated signal and owner for each.
2. **Given** a custom extension with external hosting or API costs, **When** the reader applies the total cost guidance, **Then** they include costs beyond Copilot Credits in the unit cost.

---

### User Story 6 - Govern cost across the maturity path and keep terms current (Priority: P3)

The AI council and enterprise architect need cost and licensing evidence at each maturity stage gate and a repeatable way to revalidate licensing terms, which change frequently.

**Why this priority**: Important for sustainability; builds on stories 1–5.

**Independent Test**: A reviewer can list the cost and licensing evidence required at each maturity stage gate and the commercial items to revalidate before each design authority.

**Acceptance Scenarios**:

1. **Given** a maturity stage gate, **When** the reviewer consults the guidance, **Then** they find the licensing and cost evidence required for that gate.
2. **Given** a change in Microsoft licensing terms, **When** the reader follows the revalidation guidance, **Then** they know which pages and decisions to update and where to record the change.

### Edge Cases

- Overlapping spending policies grant access even when one policy has a very low limit; the guidance must make this explicit.
- Limits are enforced asynchronously, so spend can slightly exceed a limit; budgets need headroom.
- A user loses their Microsoft 365 Copilot license while still in a Cowork spending policy; the guidance must state the effect on access.
- Licensing terminology differs between Microsoft pages (add-on versus Basic and Premium); official commercial documents win and the difference is recorded.
- Microsoft adds new services to usage-based billing; policies with auto-apply on can start consuming credits for them without review.
- Organizations on government or sovereign clouds: availability and licensing may differ; flagged as caveats only (commercial cloud assumed).
- Bundled licensing (for example, suites that include Copilot or Microsoft Agent 365) changes the per-user cost calculation; the guidance must state how to treat bundles in unit cost.
- An additional icon set is found only on an unofficial or community site: it must not be used; the official source or the fallback rule applies.
- Extensions with external hosting, API, or support costs; Copilot Credits alone understate total cost.
- A spending policy selects several credit-consuming services at once; a budget built only for Cowork understates spend.
- Copilot Chat pay-as-you-go agents are billed through a separate method; their cost appears outside the Copilot Credit spending policies and must be tracked separately.

## Requirements *(mandatory)*

### Functional Requirements

**Placement and structure**

- **FR-001**: The guidance MUST deepen the existing section `03-licensing-and-cost` by adding pages inside that section folder and linking them from the section page; changes to other sections are limited to the additions required by FR-014 (governance roles), FR-020 (roadmap stage table), FR-021 (measurement KPIs), and FR-022 (appendix registers), without restructuring them.
- **FR-002**: The section overview page `docs/03-licensing-and-cost/index.md` MAY be completely rewritten; the rewritten page MUST remain a stand-alone overview that follows the section-page contract (front matter, required headings, length target), MUST route readers to every new page through a clear reading path, and MUST resolve or re-point the foundation's deferred entries for price points, forecasting, and unit economics.
- **FR-002a**: All diagrams in section 03 (currently D-03-01 and D-03-02) MAY be redesigned or replaced, including their layout and visual style. Replaced or renumbered diagram ids MUST be updated everywhere they are referenced (diagram index, decision log, traceability), and every diagram MUST still meet the constitution: a generic and a product-specific tier per page, editable source, title, legend, caption, description, and grayscale legibility.
- **FR-002b**: Additional official Microsoft icon sets MAY be obtained to improve product-specific diagrams (for example icons for Microsoft 365 Copilot, Microsoft Purview, or cost and billing concepts). Every added set MUST come from an official Microsoft source, be recorded in the source register with retrieval date and usage terms, be used unmodified, and never be committed to the repository; where no official icon exists, the existing fallback rule applies.
- **FR-002c**: Product-specific diagrams in section 03 MUST use the Microsoft reference-architecture style: white canvas, grouped boundary boxes for scopes (for example tenant, admin center, billing), official icons with the product name next to each icon, and numbered flow steps whose meaning is explained in a numbered list below the diagram. The change of visual design MUST be recorded as a decision record (what changed, why, and whether it should later apply to other sections); applying it to other sections is out of scope for this spec.
- **FR-003**: Each new page MUST follow the foundation conventions: summary, purpose and audience, key considerations, concise recommendations, both a generic and a product-specific diagram (required on every new page and on the rewritten overview), security/governance/measurement implications, known limitations with status and verification date, deferred detail, related sections, and Microsoft Learn references.

**Subscription and license planning**

- **FR-004**: The guidance MUST describe the current entitlement options (Copilot Chat, Microsoft 365 Copilot Basic and Premium, Cowork access through usage-based billing) and their prerequisites, verified against official Microsoft sources.
- **FR-005**: The guidance MUST provide a persona-to-entitlement decision method with criteria (frequency of use, need for work-data grounding, need for delegated multi-step work, measurable value) and at least five worked persona examples.
- **FR-006**: The guidance MUST describe subscription planning: sizing license quantities per rollout wave, aligning purchases with maturity-stage gates, and the commercial items to validate before committing (Product Terms, licensing guide, agreement type). It MUST give a short overview of planning considerations per purchasing channel (for example Enterprise Agreement, Microsoft Customer Agreement, Cloud Solution Provider): true-up or renewal timing, mid-term quantity changes, and who can purchase Copilot Credits, verified against official sources and pointing to the commercial agreement for terms.
- **FR-007**: The guidance MUST describe the license lifecycle: assignment by group, inactivity signals, reclamation, reassignment, and approval roles. It MUST recommend default thresholds (review after 30 days without Copilot activity; reclaim after 60 days unless the cost owner records a justification) and state that organizations can adjust them.
- **FR-008**: The guidance MUST address licensing of related North Star components that affect total cost, including Microsoft Agent 365 and bundled suites, at overview level with status and verification date.

**Budgeting and forecasting of Copilot Credits**

- **FR-009**: The guidance MUST provide a forecasting method for Copilot Credits based on personas, expected tasks, and credits per task, with four scenarios (pilot, expected, high volume, failure or retry load) and per-persona monthly budgets. Cowork MUST be covered in depth; the other services billed in Copilot Credits through Microsoft 365 admin center cost management (verified list at authoring time) MUST be covered at overview level; Copilot Chat pay-as-you-go agents MUST be covered as a separate billing method with its own funding and tracking considerations.
- **FR-010**: The guidance MUST describe funding approaches (prepaid credits and pay-as-you-go), their consumption order, and the trade-offs, and MUST state how budgets translate into policy-level and per-user limits including Microsoft's stated minimum per-user limit.
- **FR-010a**: The forecasting method MUST be delivered as a Markdown worksheet table in the guidance (personas, users, tasks per user, credits per task, scenario multipliers, monthly total) with a labeled illustrative example, and MUST link to Microsoft's Copilot Credit Estimator for credit-per-task estimates; no separate template files are added.
- **FR-011**: The guidance MUST use unit-based models only (licenses, Copilot Credits, credits per task) and link to official Microsoft pricing pages for current prices; any numbers used in examples MUST be clearly labeled as illustrative and MUST NOT be presented as list prices.

**Cost controls**

- **FR-012**: The guidance MUST provide spending policy design patterns for at least a pilot group and a broad audience, covering scoping by security group, policy and per-user limits, alert thresholds, overlapping policies, auto-apply of new services, and limit-increase requests with an approval path. The patterns MUST recommend alerts at 50%, 75%, and 90% of the monthly policy limit, labeled as a North Star default rather than Microsoft guidance.
- **FR-013**: The guidance MUST state that a spending policy that selects Cowork is an access grant, that limits are enforced asynchronously, and the consequences for budget headroom and access control.
- **FR-014**: The guidance MUST define the administrative roles for creating, editing, and reading spending policies and billing, aligned with the governance section's separation of duties. "Cost owner" (accountable for a budget and its spending policies) and "finance partner" (sets funding approach, reviews forecasts and allocation) MUST be added as canonical roles in the glossary and included in the governance section's responsibility allocation (as a short line under its table; the full cost responsibility allocation lives in section 03).

**Usage tracking and cost allocation**

- **FR-015**: The guidance MUST name the data sources for license utilization and credit consumption, the attribution dimensions available, and known coverage gaps.
- **FR-016**: The guidance MUST describe showback as the baseline allocation model and chargeback as an option, including how to map consumption to business units, capabilities, and processes.
- **FR-017**: The guidance MUST define a monthly cost review with agenda, inputs, owners, decisions, and records, and a quarterly optimization review.

**Cost optimization and unit economics**

- **FR-018**: The guidance MUST provide an optimization playbook with at least five levers (for example license reclamation, limit right-sizing, auto-apply review, retirement of low-value or duplicate extensions, unit-cost improvement), each with a signal, an owner, and an action.
- **FR-019**: The guidance MUST define a unit economics model: cost per active licensed user, credits and cost per successful task, cost per business outcome, and total cost including external hosting, API, connector, and support costs of extensions.

**Governance, measurement, and currency**

- **FR-020**: The licensing and cost evidence required at each maturity stage gate MUST be added to the roadmap section's stage table (as a short "Cost evidence:" clause in each stage's Exit criteria), which remains its single home; the cost guidance MUST explain how to produce each evidence item and link to the roadmap rather than restating the gate criteria.
- **FR-021**: Cost KPIs introduced by this guidance MUST be defined in, or linked to, the measurement section's KPI table so each KPI has one home; they extend the existing COS-L and COS-O definitions rather than adding new ids.
- **FR-022**: The guidance MUST extend the revalidation checklist with the licensing and cost items to re-verify and MUST record divergences from earlier statements in the decision log.
- **FR-023**: All product, licensing, and billing claims MUST be verified against official Microsoft sources (Microsoft Learn preferred, Product Terms for commercial terms), cited in the source register, and labeled with status and verification date where preview, limited, or changing.
- **FR-024**: The guidance MUST NOT include customer-specific prices, agreement details, tenant identifiers, or other non-public information, and Copilot Studio licensing MUST NOT be used as a design basis.

### Key Entities

- **Persona license profile**: A persona with its usage pattern, recommended entitlement, rationale, and review signal.
- **License pool**: The set of purchased licenses with assignment, utilization, reclamation, and reassignment states.
- **Credit budget**: A monthly budget per business unit and persona, with scenario forecasts, funding approach, and limits.
- **Spending policy pattern**: A reusable policy design with scope, selected services, limits, alerts, auto-apply setting, owner, and approval path.
- **Cost allocation record**: Consumption attributed to a business unit, capability, or process for a period, used for showback or chargeback.
- **Optimization lever**: A recurring action with a signal, owner, cadence, and expected effect.
- **Unit cost metric**: A cost measure (per active user, per successful task, per outcome) with its inputs and data sources.
- **Cost gate evidence**: The licensing and cost evidence required to pass a maturity stage gate.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A reader classifies at least 9 of 10 sample personas into the intended entitlement using only the license planning guidance, within 10 minutes.
- **SC-002**: A business owner produces a four-scenario monthly credit forecast and per-persona limits for one department in under 60 minutes using only the budgeting guidance.
- **SC-003**: A platform owner correctly answers who has access and which limits apply for three overlapping-policy cases using only the cost control guidance.
- **SC-004**: The optimization playbook contains at least five levers, each with a signal, owner, cadence, and action, and every lever maps to a KPI in the measurement section.
- **SC-005**: Each maturity stage in the roadmap stage table has at least one licensing or cost evidence item, the cost guidance links to it without restating it, and each cost KPI has exactly one home.
- **SC-006**: 100% of licensing and billing claims cite an official source with a verification date; 0 unlabeled preview or changing claims remain.
- **SC-007**: 100% of new pages meet the foundation conventions and pass the documentation validator with 0 failures.
- **SC-008**: The three cost-related deferred entries from the foundation are resolved or re-pointed, with no orphaned deferred entries.
- **SC-009**: A first-time reader can find the right licensing or cost page for five sample questions (for example "who gets a license", "how much will Cowork cost us", "why did a user lose access") from the section overview in under 5 minutes.
- **SC-010**: 100% of pages in section 03 (overview and new pages) have both a generic and a product-specific diagram, every diagram is listed once in the diagram index with current ids, and every product shown with an icon uses an official Microsoft icon whose set is recorded in the source register.

## Assumptions

- Audience: program leads, platform owners, business owners, finance partners, cost owners, the AI council, and enterprise architects in a large enterprise (role names as in the glossary).
- Scope is Microsoft 365 Copilot and Copilot Cowork, plus the other services billed in Copilot Credits through Microsoft 365 admin center cost management and Copilot Chat pay-as-you-go agents (see Clarifications); Copilot Studio licensing is out of scope except for a scope statement.
- Commercial cloud is assumed; government and sovereign cloud differences are caveats.
- Showback is the default allocation model; chargeback is described as an option that depends on the organization's finance model.
- The guidance is organization-agnostic and uses illustrative examples clearly labeled as such; no list prices are stated (see Clarifications).
- The foundation's conventions, validator, and registers are reused; the diagram approach (Mermaid for generic and editable `.drawio.svg` with official icons for product-specific diagrams) stays, but the visual design of section 03 diagrams may change (FR-002c).
- Licensing terms change frequently; all facts are verified on the authoring date and revalidated through the revalidation checklist.
