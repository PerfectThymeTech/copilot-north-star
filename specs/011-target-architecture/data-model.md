# Data Model: Target Architecture

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md) | **Research**: [research.md](./research.md)

The entities are documentation content structures, realized as tables, lists, and diagrams in the section 02 pages. Table formats are in [contracts/architecture-artifacts.md](./contracts/architecture-artifacts.md).

Section 02 summarizes and links. It defines no configuration, threshold, target, decision right, risk tier rule, stage criterion, KPI definition, price, or procedure; those stay in their single homes in sections 03 to 11. Microsoft facts carry their source and status. Glossary roles and existing glossary terms are reused.

## Architecture component

| Field | Rule |
|---|---|
| name | One of the seven: Users and personas, Microsoft 365 Copilot experience, Copilot Cowork experience, Extensibility plane, Data and action plane, Control plane, Observability. Identical in every layer, diagram, the glossary, and the traceability view (FR-008, SC-005; names kept, plan decision 2026-11-26) |
| purpose | One sentence, matching the glossary description |
| responsibilities | Two to four bullets on `logical-architecture.md` |
| building blocks | 4 to 10 (R3) |
| realizing products | Named on `solution-architecture.md` and in the catalog product column |
| glossary entry, traceability row | Existing rows, updated (FR-017); the traceability row links the catalog at the end of its Capability cell (analysis decision 2026-11-26, second pass) |

**Validation**: no eighth component. A new part found in sections 03 to 11 becomes a building block or a program function. The former eighth glossary and traceability row "Adoption and enablement" is the adoption program function; program functions are traced in a separate "Program functions" table of the traceability view, after the seven component rows (analysis decisions 2026-11-26).

## Building block

| Field | Rule |
|---|---|
| name | Named after its capability (for example "Spending policies", "Remote MCP servers"); unique across the catalog; reuses the glossary term where one exists; uses the owning section's terms, and a combined name built from them is allowed (analysis decision 2026-11-26) |
| component | Exactly one of the seven |
| description | One line; links the glossary term where one exists, without restating its definition |
| realizing Microsoft product or capability | Official product name; "the organization's choice" where Microsoft sets no requirement (for example the ITSM tool, the measurement data store, the hosting technology). Includes every product a section 02 diagram or illustration shows for this building block (analysis decision 2026-11-26, fourth pass) |
| status and verification date | GA, preview, Frontier, or not documented, with date; preview and Frontier are drawn like any other building block (clarification 2026-11-26) |
| licensing dependency | Plan name only. The baseline (Microsoft 365 E5 plus Microsoft 365 Copilot) is stated once above the catalog; a building block names only plans beyond it, as "(needs <plan>)" (for example Copilot Credits, Microsoft Agent 365 or Microsoft 365 E7); links section 03; no prices (analysis decision 2026-11-26) |
| maturity stage introduced | Foundation, Controlled pilot, Production, Scale, or Agentic enterprise, from the section 10 capability unlock table (R12) |
| owning page | Exactly one page in sections 03 to 11; where the detail spans sections, "also" links to the other sections follow it (analysis decision 2026-11-26) |

**Validation**:
- About 42 to 44 building blocks.
- Every owning page exists.
- The catalog's union with the program functions and the view page links reaches all 75 content pages (FR-020, SC-013).

## Program function

| Field | Rule |
|---|---|
| name | One of six: cost management cycle, operating model and forums, adoption program, measurement program, roadmap and maturity, continuous evaluation (FR-014) |
| owning section | 03, 04, 07, 09, 10, or 11 |
| glossary roles | Canonical roles only |
| components it acts on | From the seven |
| pages it links | The owning section's pages (R11) |
| traceability row | One row in the traceability view's "Program functions" table (analysis decision 2026-11-26, second pass) |

**Validation**: names only the cadences, thresholds, or procedures needed to identify the function, each linked to its home.

## Integration path

| Field | Rule |
|---|---|
| category | One of the 11 categories in R4; third-party systems by category, vendor-neutral |
| source and target, direction | For example "Copilot or Cowork → vendor-hosted MCP server" |
| trust boundary crossed | One or more of the seven trust boundaries |
| component | The owning component |
| protocol family | Named generically (for example "remote MCP", "Microsoft Graph", "HTTPS API") |
| status | With source and date |
| home | The section 06 or 08 page |

## Dependency

| Field | Rule |
|---|---|
| dependent building block | From the catalog |
| prerequisite | A building block, a Microsoft license or service, or an organizational system |
| type | Internal, Microsoft, or organizational |
| status | For Microsoft dependencies: availability, preview status, licensing, with date |
| owning section | The page that holds the procedure; the procedure is not restated |

## Trust boundary

| Field | Rule |
|---|---|
| name | One of seven: user devices and client surfaces; Microsoft 365 service boundary (with the EU Data Boundary); tenant; Microsoft-connected services; the organization's Azure subscription; external and vendor-hosted systems; AI outside the platform (R6) |
| contains | Building blocks or entries |
| control families | Identity and access, data protection, oversharing, agent and extension controls, audit, responsible AI, residency, each linking its section 05 page |
| processor role and EU Data Boundary status | For the Microsoft-connected services entries only |

## Reference flow

| Field | Rule |
|---|---|
| name | One of the five User Story 3 flows |
| steps | The boundaries crossed in order |
| control families applied | Per crossing, linked to section 05 |

## Quality attribute

| Field | Rule |
|---|---|
| name | Availability, service health and continuity, service limits and throttling, resilience of organization-hosted parts, scale (R7) |
| what Microsoft provides | Facts with source, status, and verification date; "not documented by Microsoft" where silent |
| what the organization designs for | A short statement |
| owning section | The page that holds the detail |

**Validation**: no new target, threshold, or service level. Changing facts are added to the revalidation checklist.

## Architecture view

| Field | Rule |
|---|---|
| page | One of the eight section 02 pages (R1) |
| layer | 1 to 5 |
| question | The reader question it answers, as listed in the overview reading path |
| diagrams | One generic and one product-specific, with ids D-02-01 to D-02-16 (R13); the overview adds D-02-17 |
| illustration | Optional; at most one per page (R14) |

## Architecture principle

| Field | Rule |
|---|---|
| statement | One sentence |
| decisions that apply it | DR ids with links |

**Validation**: 5 to 7 principles. They don't restate the section 01 guiding principles, which are linked.

## Architecture decision summary

| Field | Rule |
|---|---|
| layer | 1 to 5 |
| statement | One sentence |
| decision record | DR id, linked to the decision log; the latest amendment is named |

**Validation**:
- 19 rows (15 to 20 allowed).
- Each row fixes a component's realizing product, a trust boundary, an integration path, a dependency, or a platform-wide default.
- No context or options are restated.

## Illustration

| Field | Rule |
|---|---|
| page, concept | From R14 |
| background | AI-generated, icon-free, with no text or product marks; scaled to about 1200 pixels wide and embedded as JPEG; the raw PNG is kept outside the repository |
| composition | Editable SVG with the background embedded, official icons placed on top unmodified, product names as text, and the label "Illustrative"; the SVG is also the displayed image (no separate export) and stays at or below about 400 KB (analysis decision 2026-11-26) |
| alt text and caption | The caption states that the diagrams are authoritative |
| claims | None beyond the page text and diagrams |

**Validation**:
- Legible in grayscale.
- No Copilot Studio icon, customer data, or tenant identifier.
- About four illustrations; more only with a reason recorded in research R14.

## Relationships

- A component has many building blocks; a building block belongs to one component and has one owning page.
- A product that realizes building blocks in several components has one primary component, and its other roles are named (Microsoft Agent 365: primary in the Control plane; analysis decision 2026-11-26).
- A program function acts on many components and links many pages.
- An integration path belongs to one component and crosses one or more trust boundaries.
- A dependency links a building block to a prerequisite.
- A reference flow crosses trust boundaries in order.
- An architecture view holds diagrams and at most one illustration.
- An architecture principle is applied by decision records; a decision summary points to one decision record.
