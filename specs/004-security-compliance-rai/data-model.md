# Data Model: Security, Compliance, and Responsible AI

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md)

The entities are documentation content structures, realized as tables and lists in the section 05 pages. Table formats are in [contracts/security-artifacts.md](./contracts/security-artifacts.md). Every default value is labeled "North Star default, adjustable".

## Security control

| Field | Rule |
|---|---|
| layer | One of: identity and access; devices and endpoints; data protection; apps, agents, and extensions; threat protection; compliance and audit |
| control | Short name of the control (for example "Require compliant device for Copilot and Cowork") |
| enforcing capability | Microsoft capability with a source id `[S-nnn]` |
| owner | Canonical role from the glossary |
| minimum tier | Low (baseline for all), Medium, or High, as defined in section 04 risk tiers |
| stage | Maturity stage by which the control must be in place (Foundation, Controlled pilot, Production, Scale, Agentic enterprise) |
| license | "E5 baseline" when included in Microsoft 365 E5 plus Microsoft 365 Copilot (Premium); otherwise the extra license (for example Microsoft Agent 365, Microsoft Entra ID Governance) |
| E3 fallback | Required when the control needs E5 or an extra license: the E3 capability or manual compensating control |
| status | GA, preview, or rolling out, with verification date |

Rules:
- Every control has exactly one owner role.
- Controls with minimum tier Low form the pilot readiness baseline (SC-001).
- The baseline license note lists the licenses the baseline requires and links to section 03 (FR-007).

## Tier control set

Fields: tier (Medium, High), additional controls (references to Security control rows), additional security evidence. Cumulative: High includes Medium; Medium includes the Low baseline. Tier criteria and approvers are not restated; they link to `../04-governance-operating-model/risk-tiers.md` (FR-008).

## Regulated business unit pattern

Fields: scope (Entra security groups), Cowork access (dedicated spending policy), limits, model and web settings (default on; turning off needs a documented reason approved by the AI council), mandatory labeling, approvals. Cost mechanics link to `../03-licensing-and-cost/spending-policy-patterns.md` (FR-022).

## Default setting

| Setting | North Star default | Turn-off rule |
|---|---|---|
| Web search grounding | On, with DLP for sensitive prompts | Documented reason (regulatory, contractual, data residency, or verified risk) approved by the AI council; preference is not a reason |
| Anthropic models | On | Same |
| Cowork browsing | On, under device and browsing policies | Same |
| Device access | MFA plus managed or compliant device for Copilot and Cowork; no unmanaged access | Exception through the section 04 exception process |
| Cowork action approvals | Built-in: Cowork asks before sensitive actions; "Don't ask again" lasts only for the current conversation; no admin setting | High-tier scenarios rely on enforceable controls (DLP, spending policy and audience scope, plugin and MCP tool blocking, audit review) |
| Sensitivity labeling | Default label for new documents and email; auto-labeling of sensitive information types (E5); encryption on highest labels; mandatory labeling for regulated business units | Label names are tenant-specific (deferred) |

## Oversharing wave

States: scoped → assessed → remediating → closed (or blocked).

| Field | Rule |
|---|---|
| scope | Sites and users in the rollout wave |
| assessment | Purview DSPM data risk assessment and SharePoint Advanced Management reports, with source ids |
| findings | High, medium, low risk, each with a site owner |
| temporary controls | For example restricted content discovery; recorded as an exception of at most 90 days |
| closure criterion | All high-risk findings fixed or under a temporary control recorded as an exception; medium and low findings have owner and due date; site owner access reviews complete |
| decision | Security and compliance reviewer (accountable), site owners (responsible), per section 04 |

One worked wave example applies the closure criterion (SC-012).

## Compensating control

Fields: gap (documented product gap, for example a Purview capability not supported for Cowork), status and verification date, compensating measure, owner, review trigger (revalidation checklist). Every documented Purview gap for Cowork has one row (SC-004).

## Threat scenario

Fields: scenario, affected experience (Microsoft 365 Copilot, Copilot Cowork, agent, plugin, connector, MCP server), preventive control, detection capability (with license and status), containment action, evidence source. At least: prompt injection through content or web pages, jailbreak attempt, data exfiltration through actions or connectors, oversharing exposure, risky insider use, compromised or ownerless agent, malicious or vulnerable plugin, sensitive data sent to a non-Microsoft AI app (eight scenarios for SC-003).

## AI incident

| Field | Rule |
|---|---|
| severity | Critical (sensitive data left the organization or an agent acted harmfully), High, Medium, Low |
| triage target | Critical 1 hour; High 4 hours; Medium and Low 1 business day |
| containment target | Critical 4 hours; High 24 hours; Medium and Low handled in the weekly operations review |
| root cause review | Within 10 business days for Critical and High |
| containment actions | Documented controls only (for example block agent or plugin, remove user from the spending policy that grants Cowork, revoke sessions), each with a source id |
| roles | Detection and triage: operations and support; incident decision: security and compliance reviewer; ownerless agent: platform owner as temporary owner |
| evidence | Audit, activity explorer, eDiscovery |
| lessons learned | Fed to the quarterly governance review (section 04) |

States: detected → triaged → contained → investigated → recovered → reviewed.

## Compliance obligation mapping

Fields: framework (EU AI Act, GDPR, ISO/IEC 42001, NIST AI Risk Management Framework; examples only), obligation, Microsoft capability or commitment (with source id), organization responsibility, evidence, owner. Every row is labeled as an example; legal interpretation is the organization's responsibility.

## Responsible AI impact assessment

| Tier | Depth | Content | Reviewer |
|---|---|---|---|
| Low | Self-check, 5 questions | Purpose, data, affected people, human review, misuse | Maker (self) |
| Medium | Short form | Purpose, affected people, potential harms, mitigations, transparency, monitoring owner | platform owner |
| High | Full assessment | Short form plus data, human oversight design, harms analysis per principle, monitoring plan | security and compliance reviewer (independent review) before the AI council decides |

Principles: Microsoft's six responsible AI principles (fairness, reliability and safety, privacy and security, inclusiveness, transparency, accountability) as the North Star default, adjustable.

## Security evidence

Fields: evidence item, producing capability (with source id), stage gate that consumes it. The stage gate evidence lives in the section 10 stage table as a "Security evidence:" clause; section 05 explains how to produce it (FR-020).

## Security KPIs

The existing SEC-L and SEC-O definitions in section 09 are extended; no new KPI ids (FR-019).

## Glossary additions

Terms (not roles): security control baseline, compensating control, AI incident, prompt injection (direct and indirect) and jailbreak (Learn terms), shadow AI (non-Microsoft AI apps), responsible AI impact assessment, and any renamed Microsoft capability verified in research. No new roles.
