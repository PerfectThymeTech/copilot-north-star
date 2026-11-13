# Data Model: North Star Documentation Foundation

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md)

The "data" is documentation content and its metadata. Entities map to the spec's Key Entities and
are realized as Markdown pages, front matter, and register tables (formats in
[contracts/](./contracts/)).

## Documentation Section

| Field | Description | Rule |
|---|---|---|
| id | Two-digit number and slug, for example `06-extensibility` | Unique; stable once published |
| title | Human title | Matches the entry-page index |
| purpose | One sentence | Required |
| audience | Roles who use the section | At least one Role |
| summary | Standalone executive summary | Required; opens the page |
| key considerations | Topic coverage per the matching FR | Required |
| recommendations | A small number of concise, concrete recommendations; material assumptions, trade-offs, alternatives, and cost noted briefly inline | 3–7 items |
| diagrams | One generic and one product-specific Diagram entry | Both tiers for sections 01–11 (FR-017) |
| related sections | Links to upstream and downstream sections | At least one |
| deferred detail | Marked placeholders for later specs | Explicitly labeled |
| security/governance/measurement | Implications or a link to the home section | Required (FR-022) |
| references | Microsoft Learn links, each tied to a Source Record | Required (FR-003, FR-019) |
| detail status | `foundation` or `deferred` | Required |

Relationships: has many Diagrams, cites many Source Records, links to other Sections.
Each topic has exactly one home Section (FR-004).

## Diagram

| Field | Description | Rule |
|---|---|---|
| id | `D-<section number>-<nn>`; section number `00` is used for the entry page | Unique across the docs; a diagram reused on another page keeps its original id |
| tier | `generic` or `product-specific` | Required |
| title | Short title | Required |
| legend | Meaning of shapes, colors, icons | Required |
| caption | The decision the diagram supports | Required |
| alt text | Text description | Required; legible in grayscale |
| source | Inline Mermaid block or `.drawio.svg` path | Editable source mandatory (FR-018) |
| section | Owning Section | Exactly one |
| icon sources | Source Records for icon sets used | Required for product-specific; icons are embedded in the diagram file, never referenced from ignored paths |

## Source Record

| Field | Description | Rule |
|---|---|---|
| id | `S-<nnn>` | Unique |
| title, url | Document name and link | Microsoft Learn preferred |
| retrieved | Verification date (YYYY-MM-DD) | Required |
| status | `verified`, `preview`, `limited`, `unverified`, `draft-only` | Required |
| notes | Caveats such as regional limits | Optional |

State transitions: `unverified` → `verified` | `preview` | `limited` after review; any status → re-verify
on each revalidation cycle and update `retrieved`.

## Maturity Stage

Fields: id, name, objectives, mandatory controls, KPIs (links to KPI), exit criteria, entry criteria
(equals previous stage exit). Stages are ordered; progression requires meeting all exit criteria
(FR-014). Stages for this spec: Foundation, Controlled pilot, Production, Scale, Agentic enterprise
(derived from the draft, to be validated).

## KPI

Fields: id, name, dimension (adoption, business value, quality, security and compliance,
reliability, cost, reuse, governance), type (`leading` or `outcome`), definition, data source,
review cadence, known coverage gap. Each KPI belongs to exactly one dimension.

## Extension Type

Fields: id (built-in capability, skill, plugin/connector, no-code agent, declarative agent,
custom-engine agent), when to use, typical owner, certification tier, lifecycle stages, cost
considerations. Copilot Studio is excluded. Selection guidance defines a single recommended type
per scenario (spec User Story 3).

Lifecycle states for any extension: intake → triage → design → build → evaluate → certify →
deploy → operate → recertify or retire.

## Role

Fields: id, name, responsibilities, decision rights. The canonical list lives in the glossary and
front matter `audience` values must come from it. Initial roles: platform owner, security and
compliance reviewer, business owner, maker/developer, operations and support, adoption champion,
AI council, program lead, enterprise architect. Used in the responsibility allocation (decision,
does, consulted, informed).

## Traceability Entry

Fields: component id and name (from the glossary), capability realized, realizing Microsoft product,
sections that use it, requirement ids supported. Every component named in a diagram must have one
entry (constitution Principle III).

## Exception Record

Fields: id, scope, owner, rationale, approver, granted date, expiry date, review date, status
(`active`, `expired`, `closed`). Template in `docs/12-appendix/exception-template.md`.

## Decision Record

Fields: id (`DR-<nnn>`), title, status (`proposed`, `accepted`, `superseded`), date, context,
options, decision, consequences, affected sections and diagrams. Also used to record draft-versus-
official discrepancies (FR-020, SC-008).

## Glossary Term

Fields: term, definition, source id, preferred product name, deprecated synonyms. Includes the
component names shared by all architecture layers (constitution Principle III).
