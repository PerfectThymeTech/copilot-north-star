# Contract: Governance Artifacts

Formats for the reusable tables in section 04 pages. Organization-specific values are placeholders. North Star default values are labeled "North Star default, adjustable".

## Governance bodies (operating-model.md)

| Body | Mandate | Members (roles) | Decides | Cadence |
|---|---|---|---|---|

At least four rows: AI council; Copilot center of excellence; business-unit governance; security and compliance function. The AI council charter follows as a short list: purpose, membership, quorum, decision rights, escalation path, cadence.

## Operating model options (operating-model.md)

| Option | Choose when | Kept central | Federated | Trade-off |
|---|---|---|---|---|

Three rows: centralized, federated, hub-and-spoke (North Star default).

## Responsibility allocation (decision-rights-and-forums.md)

| Activity | <canonical role columns> |
|---|---|

Cells: R, A, C, I. Exactly one A per row. Cost activities link to the cost responsibility allocation on `../03-licensing-and-cost/spending-policy-patterns.md`.

## Forums (decision-rights-and-forums.md)

| Forum | Members | Cadence | Inputs | Decisions | Records |
|---|---|---|---|---|---|

## Policy catalog (policy-framework.md)

| Policy area | Layer | Owner | Enforcing capability | Review cadence |
|---|---|---|---|---|

Five areas at least: acceptable use; data access and protection; extensibility; autonomy and human approval; cost.

## Scope decision rules (policy-framework.md)

| Request | Rule | Outcome |
|---|---|---|

Outcome is one of: in scope; out of scope; escalate.

## Risk tiers (risk-tiers.md)

Criteria table:

| Criterion | Low | Medium | High | Prohibited |
|---|---|---|---|---|

Tier requirements table:

| Tier | Minimum evidence | Approver | Decision time | Recertification |
|---|---|---|---|---|

Followed by the classification rule (highest triggered criterion wins; any Prohibited criterion means Prohibited) and the third-party rule (never below Medium; vendor review).

## Lifecycle (agent-and-extension-lifecycle.md)

| Stage | Gate | Evidence | Approver | Enforcing control |
|---|---|---|---|---|

## Approval workflow (approvals-and-exceptions.md)

| Step | Low | Medium | High |
|---|---|---|---|

Separation of duties: a list of conflicts and alternative approvers.

## Exception (approvals-and-exceptions.md and the appendix template)

Fields as in [data-model.md](../data-model.md#exception), using `../12-appendix/exception-template.md`.

## Governance reviews (monitoring-and-improvement.md)

| Review | Cadence | Owner | Evidence | Capability |
|---|---|---|---|---|
