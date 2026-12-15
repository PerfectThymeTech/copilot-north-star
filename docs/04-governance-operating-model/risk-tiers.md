---
title: Risk tiers
section: 04-governance-operating-model
status: foundation
audience: [AI council, platform owner, security and compliance reviewer, business-unit governance lead, maker/developer]
last-reviewed: 2026-11-16
diagram-style: reference
length-justification: The criteria and requirements tables must sit on one page so a reader can classify a request and find its evidence, approver, and timing without leaving it.
---

# Risk tiers

## Summary

Every in-scope request for an agent, plugin, skill, connector, or Copilot Cowork scenario gets exactly one risk tier: Low, Medium, or High. Requests that meet a Prohibited criterion are not allowed at any tier. Five criteria decide the tier: audience, data sensitivity, actions, external connectivity, and autonomy. The highest tier triggered by any criterion wins; any Prohibited criterion makes the request Prohibited. The tier sets the minimum evidence, the approver, the decision time, and the recertification interval. Third-party and partner agents are never below Medium. These tiers replace the retired certification tiers.

## Purpose and audience

Business-unit governance leads classify requests at intake; approvers and makers use the tier to plan evidence and timing.

## Key considerations

### Risk tier criteria

Apply [scope decision rules](./policy-framework.md) first; Copilot Studio requests are out of scope and are not tiered.

| Criterion | Low | Medium | High | Prohibited |
|---|---|---|---|---|
| Audience | Personal | Team or department; organization-wide or external | – | – |
| Data sensitivity | The user's own or public data | Internal business data | Confidential or regulated data | – |
| Actions | Read-only, or drafts presented to the user | Writes to the user's own files, mail, or calendar | Sends externally, or writes to shared or business systems | – |
| External connectivity | Microsoft 365 data only | Approved connectors or an external publisher whose certification is evidenced in vendor review | Non-certified external services, or a write-capable MCP server | – |
| Autonomy | User-initiated, output reviewed by the user | Multi-step or scheduled, with approval before sensitive actions (Cowork default) | Unattended actions without approval | Consequential automated decisions about people without human review |

Classification rule: "the highest tier triggered by any criterion wins; any Prohibited criterion makes the request Prohibited". An organization-wide audience alone gives Medium; another criterion must raise it to High. Cowork asks the user for approval before an automated task sends email, posts a message, or changes a shared system [S-006], which is the Medium autonomy baseline.

### Risk tier requirements

Evidence is cumulative: Medium includes Low, High includes Medium.

| Tier | Minimum evidence | Approver | Decision time (North Star default, adjustable) | Recertification (North Star default, adjustable) |
|---|---|---|---|---|
| Low | Named owner, purpose, data sources, audience | business-unit governance lead | 5 business days | 12 months |
| Medium | Data and permission review, test results, support contact, rollback plan; vendor review for third parties | platform owner | 10 business days | 6 months |
| High | Threat model, responsible AI review, human approval design, audit and monitoring plan, passed security and compliance review | AI council (accountable) after the security and compliance reviewer's review passes (responsible) | 20 business days | 3 months |
| Prohibited | None; rejected at intake | – | – | – |

When separation of duties blocks the normal approver, the Copilot center of excellence or another business unit's governance lead approves (see [approvals and exceptions](./approvals-and-exceptions.md)).

### Risk tier rules for preview and third parties

- **Preview rule**: a High-tier request must not rely solely on a preview or cloud-limited governance feature, such as the MCP server Requests tab (preview, verified 2026-11-16) [S-084]. At least one generally available control or a documented manual control must also apply.
- **Third-party rule**: partner and third-party agents are classified with the same criteria and are never below Medium. Before availability, a vendor review covers data handling, permissions, publisher verification, and support. Partner agents appear in the registry [S-097]. The *built by external publishers* option (verified 2026-12-15) [S-087] identifies origin only. Use vendor-review evidence, not this setting, for any certification or publisher verification used in tiering. Apply [Agent 365 settings S03–S04](./agent-365-settings.md#agent-365-settings) before granting access.

### Risk tier mapping from certification tiers

Personal maps to Low, departmental to Medium, and enterprise or high-impact to High, unless the criteria give a higher tier.

### Risk tier worked classifications

| Request | Deciding criterion | Tier |
|---|---|---|
| Personal agent summarizing the user's own mail | All criteria Low | Low |
| Organization-wide declarative agent on public HR policies, read-only | Audience: organization-wide | Medium |
| Cowork scenario sending email to external customers | Actions: sends externally | High |

## Recommendations

1. Classify every in-scope request with the five criteria at intake and record the deciding criterion.
2. Route each tier to its approver and track decision times against the North Star defaults.
3. Set a recertification date at approval and review overdue items in the quarterly governance review.
4. Add a generally available or manual control to every High-tier request that uses a preview feature.
5. Complete a vendor review before any partner or third-party agent is made available.

## Diagrams

### D-04-09 – Risk tier classification

**Tier**: generic

```mermaid
flowchart TD
    A["New request"] --> S{"In scope?"}
    S -- "No" --> O["Out of scope"]
    S -- "Yes" --> P{"Any Prohibited criterion?"}
    P -- "Yes" --> X["Prohibited: reject"]
    P -- "No" --> H{"Any High criterion?"}
    H -- "Yes" --> HT["High: AI council after security review"]
    H -- "No" --> M{"Any Medium criterion or third party?"}
    M -- "Yes" --> MT["Medium: platform owner"]
    M -- "No" --> LT["Low: business-unit governance lead"]
```

**Legend**: Diamonds are decisions checked from top to bottom; rectangles are outcomes with their approver.

**Caption**: Supports assigning exactly one tier, and its approver, to any in-scope request.

**Description**: A new request is first checked for scope; out-of-scope requests stop. An in-scope request with any Prohibited criterion is rejected. Otherwise, any High criterion gives High, approved by the AI council after the security review. Without a High criterion, any Medium criterion or a third-party publisher gives Medium, approved by the platform owner. All other requests are Low, approved by the business-unit governance lead.

**Sources**: Facts only: [S-084].

### D-04-10 – Risk tier approval and availability

**Tier**: product-specific

![Diagram of risk tier approval: a requester submits a request to intake, the five criteria set the risk tier, the business-unit governance lead approves Low, the platform owner approves Medium, the security and compliance reviewer reviews High before the AI council decides, the approval sets agent availability by audience in the Microsoft 365 admin center, and the agent registry in Microsoft Agent 365 lists the approved asset with its owner.](./diagrams/risk-tiers.drawio.svg)

**Steps**:

1. The requester submits the request to intake, where scope rules apply.
2. Intake sends the in-scope request to the five risk criteria.
3. The highest triggered criterion sets the risk tier.
4. A Low request goes to the business-unit governance lead.
5. A Medium request goes to the platform owner.
6. A High request goes to the security and compliance reviewer.
7. After the review passes, the AI council decides.
8. The decision sets availability by audience: Just me, specific users or groups, or the entire organization [S-090]; dashed lines show Low and Medium decisions doing the same.
9. The agent registry lists the approved asset with its owner for recertification.

**Legend**: Boundary boxes show the stages; numbered markers match the Steps list; dashed lines are unnumbered parallel flows. Icons ([icon register](../12-appendix/icon-register.md)): Power Platform [S-073]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559].

**Caption**: Shows how a request moves from intake to tier, approver, and availability scope.

**Description**: In request intake, a requester submits a request and the scope rules apply. In classification, the five criteria set the risk tier. In approval, the business-unit governance lead approves Low, the platform owner approves Medium, and High goes to the security and compliance reviewer and then to the AI council. In the Microsoft 365 admin center, the decision sets availability by audience, and the agent registry in Microsoft Agent 365 lists the asset with its owner.

**Sources**: [S-002], [S-073], [S-082], [S-090], [S-559].

## Security, governance, and measurement implications

Control configuration per tier: [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md). Approval steps and exceptions: [Approvals and exceptions](./approvals-and-exceptions.md). Recertification on time and decision times feed GOV-L and GOV-O in [Measurement](../09-measurement-kpis/kpi-catalog.md).

## Known limitations and status

- Risk tiers are a North Star design, not a Microsoft classification.
- The external-publisher setting doesn't verify publishers. See the [third-party rule](#risk-tier-rules-for-preview-and-third-parties) for the current label and required evidence.
- Tool-level MCP control is rolling out and supports only some MCP servers (verified 2026-11-16) [S-084].

## Deferred detail

- Deferred: certification evidence templates per tier (deepen in 04-governance-operating-model)
- Controls and security evidence per tier: [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md)

## Related sections

- [Governance operating model overview](./index.md)
- [Policy framework](./policy-framework.md)
- [Approvals and exceptions](./approvals-and-exceptions.md)
- [Agent and extension lifecycle](./agent-and-extension-lifecycle.md)
- [Extensibility](../06-extensibility/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-087] Agent settings in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-090] Agents admin guide for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/copilot/agent-essentials/m365-agents-admin-guide
- [S-097] Ecosystem partner agents available in Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/third-party-agents
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
