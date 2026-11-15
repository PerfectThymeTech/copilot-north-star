# Data Model: Licensing and Cost Management

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md)

The entities are documentation content structures, realized as tables and lists in the section 03 pages (formats in [contracts/cost-artifacts.md](./contracts/cost-artifacts.md)).

## Persona license profile

| Field | Rule |
|---|---|
| persona | Role-based name, organization-agnostic |
| usage pattern | Frequency of use, need for work-data grounding, need for delegated multi-step work |
| recommended entitlement | Exactly one of: Copilot Chat; Microsoft 365 Copilot (Premium); Microsoft 365 Copilot (Premium) plus Cowork access |
| rationale | One sentence |
| review signal | What triggers re-evaluation (for example inactivity, role change) |

At least five worked personas (FR-005).

## License pool

States: purchased (unassigned) → assigned (by group) → active → inactive (no activity for 30 days, review) → reclaim candidate (60 days, unless justified) → reclaimed → reassigned. Each transition names the approving role (cost owner, platform owner). Purchased but unassigned licenses are an optimization signal.

## Credit budget

| Field | Rule |
|---|---|
| business unit, persona | Required |
| users, tasks per user per month, credits per task | Inputs; credits per task from Microsoft's estimator |
| scenario | pilot, expected, high volume, retry |
| monthly credits | Calculated |
| funding approach | Pre-purchase plan, capacity pack, pay-as-you-go |
| policy limit, per-user limit | Per-user limit at or above Microsoft's stated minimum |
| example flag | Numbers marked illustrative |

## Spending policy pattern

Fields: name, purpose, scope (security groups), selected services, policy limit, per-user limit, alerts (50%, 75%, 90% North Star default), auto-apply setting, billing method, cost owner, credit-request routing and approver, overlap notes.

## Cost allocation record

Fields: period, business unit or capability or process, source dimension (policy, user, group, agent, service, funding source), credits, licenses, allocation model (showback default, chargeback option).

## Optimization lever

Fields: lever, signal, owner, cadence (monthly or quarterly), action, related KPI id in section 09 (COS-L or COS-O, whose definitions are extended by this feature). At least five levers (FR-018).

## Unit cost metric

Fields: metric (cost per active licensed user, credits per successful task, cost per business outcome, total cost per extension), inputs, data sources, includes external costs (yes/no).

## Cost gate evidence

Lives in the section 10 stage table (single home) as a short "Cost evidence:" clause in each stage's Exit criteria cell. Section 03 pages describe how to produce each item.

## Roles (glossary additions)

- **cost owner**: accountable for a budget, its spending policies, and reclamation decisions for a scope; often the business owner or a named delegate.
- **finance partner**: sets the funding approach, reviews forecasts and allocation.
- **business owner** (existing role, summary adjusted): owns the use case value, funding request, and acceptance of risk and support.
