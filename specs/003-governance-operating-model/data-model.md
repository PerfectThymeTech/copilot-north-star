# Data Model: Governance Operating Model

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md)

The entities are documentation content structures, realized as tables and lists in the section 04 pages. Formats are in [contracts/governance-artifacts.md](./contracts/governance-artifacts.md).

## Governance body

| Field | Rule |
|---|---|
| name | One of: AI council; Copilot center of excellence (central team); business-unit governance (led by the business-unit governance lead); security and compliance function |
| mandate | One sentence |
| members | Canonical roles from the glossary only |
| decision scope | Decisions the body takes; each decision has exactly one deciding body |
| cadence | North Star default, adjustable (see Forum) |
| inputs, records | Required |

The AI council entry includes a charter: purpose, membership, quorum, decision rights, escalation path, and cadence (FR-023).

## Operating model option

| Field | Rule |
|---|---|
| option | centralized; federated; hub-and-spoke (North Star default) |
| when to choose | Criteria, for example number of business units, regulatory spread, maturity stage |
| decisions kept central | Required for hub-and-spoke: enterprise AI policy, risk tiers, High-tier approvals, platform configuration, exceptions |
| decisions federated | Required for hub-and-spoke: Low-tier intake and approval, local reviews, adoption |

## Responsibility assignment

Fields: activity, R, A, C, I by canonical role. Rule: exactly one **A** per activity. The rows must be consistent with the cost responsibility allocation in section 03; cost activities link there instead of being repeated.

## Forum

Fields: name, members (roles), cadence, inputs, decisions, records. North Star defaults, adjustable:
- AI council: monthly, plus ad hoc for High-tier decisions and escalations.
- Design authority and publishing board: every 2 weeks.
- Business-unit governance review: monthly.
- Operations review: weekly during pilots, monthly in production.
- Quarterly governance review: recertification, access reviews, policy updates.

## Policy

Fields: policy area (acceptable use; data access and protection; extensibility; autonomy and human approval; cost), layer (1 enterprise AI policy, 2 platform policy, 3 solution assurance, 4 lifecycle governance), owner (role), enforcing Microsoft capability (with source id), review cadence.

## Risk appetite statement

Fields: risk category, appetite (avoid, minimize, accept with controls), tolerance indicator (linked to a KPI), owner. Organization-specific values are placeholders and labeled as such.

## Scope decision rule

Fields: request type, rule, outcome (in scope; out of scope; escalate to AI council). Out-of-scope products (for example Copilot Studio) are routed out without a design.

## Risk tier

| Field | Rule |
|---|---|
| tier | Exactly one of: Low; Medium; High; or the Prohibited category |
| criteria | Audience size, data sensitivity, write or action capability, external connectivity, autonomy; thresholds must classify the ten quickstart SC-003 requests as expected (for example organization-wide read-only on public data = Medium; the user's own data = Low) |
| classification rule | The highest tier triggered by any criterion wins; any Prohibited criterion makes the request Prohibited |
| minimum assurance evidence | Cumulative: Medium includes Low, High includes Medium |
| approver | Low: business-unit governance lead; Medium: platform owner; High: AI council (accountable) after the security and compliance reviewer's review passes (responsible) |
| decision time | North Star default, adjustable: 5 / 10 / 20 business days |
| recertification interval | North Star default, adjustable: 12 / 6 / 3 months |
| third-party agents | Never below Medium; vendor review required |

Mapping from the retired certification tiers (for section 06 migration): personal maps to Low, departmental to Medium, and enterprise or high-impact to High, unless the criteria give a higher tier.

## Lifecycle stage

States: requested → reviewed (tier assigned) → approved → published (available to an audience) → monitored → recertified → retired (or blocked).

Each transition names the gate, the evidence, the approver, and the enforcing control (Agent 365 registry or admin center availability). Ownerless state: the platform owner becomes temporary owner, and the asset is resolved within 30 days (North Star default) by assigning an owner, blocking it, or removing it.

## Exception

Fields: id, scope, owner (role), rationale, compensating controls, approver (role), granted, expires (at most 90 days, North Star default), review date, status (active, expired, closed). Default at expiry: the exception lapses and the control applies again.

## Governance evidence

Fields: evidence item, producing capability (with source id), forum or stage gate that consumes it, cadence. The stage gate evidence lives in the section 10 stage table as a "Governance evidence:" clause; section 04 explains how to produce it.

## Roles (glossary additions)

- **business-unit governance lead**: runs intake, first-line approval of Low-tier requests, and local reviews for a business unit.
- Term (not a role): **Copilot center of excellence**, the central governance body staffed by platform owner, program lead, enterprise architect, and security and compliance reviewer.
- Terms: **risk tier**, **Prohibited (risk category)**. The **certification tier** term is retired and points to risk tier.
