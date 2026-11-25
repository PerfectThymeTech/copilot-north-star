---
title: Testing and operations
section: 06-extensibility
status: foundation
audience: [maker/developer, operations and support, platform owner, security and compliance reviewer, cost owner]
last-reviewed: 2026-11-19
diagram-style: reference
length-justification: The test, signal, and trigger lists must sit together so a reader can prepare release readiness and the recertification plan for any tier from this page alone.
---

# Testing and operations

## Summary

Each extension published to the organization is tested at its risk tier's depth before release and monitored after it. Tests cover function, permission and data boundaries, adversarial behavior, host compatibility, and cost, on the exact package that ships. After release, six signals feed a monthly operations review: usage, audit, credit consumption, quality, incidents, and registry status. An extension is recertified at its tier's cadence in section 04 and whenever its owner, data, permissions, tools, policy, or business process changes, or its owner changes its model, connectors, MCP servers, or hosts; Microsoft-side and vendor-side changes are re-tested through section 11. Test packs and evaluation metrics are in section 11.

## Purpose and audience

Makers and developers plan tests and attach results; operations and support, platform owners, and cost owners run the review; security and compliance reviewers check High-tier evidence. User-managed extensions follow [Publishing and catalog](./publishing-and-catalog.md). Copilot Studio is out of scope.

## Key considerations

### Pre-release tests by tier

North Star design; tests are cumulative across the [risk tiers](../04-governance-operating-model/risk-tiers.md).

| Test | Low | Medium | High |
|---|---|---|---|
| Functional | Sample prompts in each target host | Test set with expected results; regression on every version | Plus failure cases and the human approval step |
| Permission and data boundary | One restricted test user | Permitted and restricted users; denied consent; connector index scope | Plus sensitivity labels, DLP, block and unblock |
| Adversarial | Depth from the [threat model](./extension-threat-model.md): self-check | Threat-model review | Red-team test |
| Host compatibility | Each claimed host | Each host and client within [host limits](./extension-types.md) | Plus host changes due in the release window |
| Cost | Not required | Credits used by the test set | Credits per task against the spending policy, with the cost owner |

Microsoft's guidance is to test the exact versioned package in every claimed experience; a pass in Cowork doesn't establish a pass in Copilot Chat. Use permitted and restricted test identities, denied consent, and block and unblock tests, and classify the result as Ready, Blocked, or Ready with limitations [S-135].

A connector can expose more than intended. Synced Copilot connectors store an access control list with each item, and admins can trigger full crawls [S-163]; federated connectors use the user's own identity and permissions [S-164]. Test it: after a full crawl, a restricted user asks for a known item they must not see; any answer from it fails the test.

### Test mechanics

- **Developer mode**: type `-developer on` in Copilot Chat to see whether the orchestrator selects your plugin; licensed Microsoft 365 Copilot only [S-270].
- **Sideloading**: needs "Upload custom apps" turned on in the Teams admin center setup policy [S-270]; install the exact ZIP for your own account [S-135].
- **Cowork**: upload the package and share it with "Only you" or a named test audience [S-258], [S-135].
- **Local MCP servers**: expose them through dev tunnels for testing only [S-125]; production hosting follows [Connectors and actions](./connectors-and-actions.md).

### Post-release signals

| Signal | Source | Owner | Cadence |
|---|---|---|---|
| Usage | Agents usage report (preview): declarative, SharePoint, and custom-engine agents; 7 or 30 days [S-256] | Platform owner | Monthly |
| Audit | Purview audit: `AgentId`, `AgentName`, `AgentVersion`, `AISystemPlugin`, `CreatePlugin`, `DeletePlugin` [S-103] | Security and compliance reviewer | Monthly; High weekly in the first month |
| Credit consumption | Copilot > Cost Management, credits by agent and service [S-065] | Cost owner | Monthly |
| Quality | User feedback; test pack runs ([Quality evaluation](../11-continuous-evaluation/quality-evaluation.md)) | Extension owner | Each release; test runs by tier per section 11 |
| Incidents | [Incident response](../05-security-compliance-responsible-ai/incident-response.md) records | Operations and support | As they occur |
| Registry status | Agent registry and Tools registry: blocked, ownerless, shared by creator [S-082], [S-255] | Platform owner | Monthly |

Observability of agent activity needs Agent 365 or Microsoft 365 E7 [S-081]; on the Agent overview, Agent 365 licenses are required for data collection only for third-party agents [S-278]. Agent registry inventory is included with Microsoft 365 plans [S-081]. Credits and costs: [Licensing and cost](../03-licensing-and-cost/usage-tracking-and-showback.md).

### Recertification triggers

Recertify at the tier cadence in [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md), and also when any of these change:

- owner (an ownerless extension follows the section 04 ownerless process);
- the item's own model choice (audit records can show the model provider and name; Cowork records don't [S-103]);
- data source or permissions;
- a connector or MCP server the owner adds, swaps (including a change of vendor), or reconfigures;
- a host the owner adds or removes;
- a new, removed, or changed tool of a connector or MCP server, whoever makes the change;
- policy, including tier criteria or DLP;
- business process the extension supports.

Microsoft-side and vendor-side changes to a model, connector, MCP server, host, or host limits, other than tool changes, are re-tested through the trigger runs in [Quality evaluation](../11-continuous-evaluation/quality-evaluation.md).

A failed quality rerun or a security incident also starts recertification. High-tier extensions repeat the red-team test at each recertification ([threat model](./extension-threat-model.md)).

## Recommendations

1. Test the exact package that will ship, in every claimed host, and attach the results to the release.
2. Include a restricted test user and, for connectors, a known out-of-scope item in every Medium and High test set.
3. Hold one monthly operations review per portfolio covering all six signals.
4. Record every trigger in the governance record and start recertification within the tier's decision time.
5. Retire extensions with no usage for two review cycles through [Publishing and catalog](./publishing-and-catalog.md).

## Diagrams

### D-06-15 – Test, release, monitor, and recertify loop

**Tier**: generic

```mermaid
flowchart LR
  T["Tests by tier"] --> G{"Ready?"}
  G -- "No" --> F["Fix and build new candidate"]
  F --> T
  G -- "Yes" --> R["Release to scoped audience"]
  R --> M["Monitor signals"]
  M --> Q{"Trigger or due date?"}
  Q -- "No" --> M
  Q -- "Yes" --> C["Recertify"]
  C -- "Pass" --> M
  C -- "Change needed" --> T
  C -- "End of life" --> X["Retire"]
```

**Legend**: Rectangles are activities; diamonds are decisions; arrows show order.

**Caption**: Supports deciding when an extension is ready to release and when it must return to testing or recertification.

**Description**: An extension is tested at the depth of its tier. If it isn't ready, the owner fixes it, builds a new candidate, and tests again. A ready extension is released to a scoped audience and monitored. While no trigger occurs and recertification isn't due, monitoring continues. A trigger or due date starts recertification: a pass returns to monitoring, a needed change returns to testing, and end of life leads to retirement.

**Sources**: Facts only: [S-135].

### D-06-16 – Testing and operations in Microsoft 365

**Tier**: product-specific

![Diagram of extension testing and operations: a maker or developer tests the extension by tier in Microsoft 365 Copilot developer mode or a test tenant, releases it to the Microsoft Agent 365 agent registry, the Agents usage report and Cost Management in the Microsoft 365 admin center and audit in Microsoft Purview feed the owner's operations review, Application Insights monitors an organization-hosted MCP server as the organization's choice, a recertification trigger is detected, and recertification follows section 04.](./diagrams/testing-and-operations.drawio.svg)

**Steps**:

1. The maker or developer runs the tests for the extension's tier in developer mode or a test tenant.
2. The tested package is released and appears in the Agent registry.
3. Usage and credit signals from the Agents usage report and Cost Management reach the monthly operations review.
4. Audit records from Microsoft Purview are reviewed (dashed: MCP server telemetry from Application Insights, the organization's choice).
5. The review detects a recertification trigger.
6. Recertification runs at the cadence and with the approver set in section 04.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; dashed connectors are unnumbered inputs; official Microsoft Agent 365 icon from the Power Platform set [S-073] and Azure Application Insights icon [S-005], shown as the organization's choice, not a Microsoft requirement; Microsoft 365 Copilot, the Microsoft 365 admin center reports, and Microsoft Purview audit have no official icon and are shown as a generic glyph or labeled neutral shapes; generic Microsoft 365 glyphs [S-002] show people, the review, the trigger, and recertification.

**Caption**: Shows where tests run, which Microsoft sources supply post-release signals, and where recertification is decided.

**Description**: In the test tenant or developer mode, a maker or developer tests the extension by tier in Microsoft 365 Copilot and releases it to the Microsoft Agent 365 Agent registry. In production, the Microsoft 365 admin center supplies the Agents usage report and Cost Management, Microsoft Purview supplies audit records, and Application Insights optionally monitors an organization-hosted MCP server. All feed the monthly operations review run by the owner with operations and support. When the review detects a trigger, recertification follows section 04.

**Sources**: [S-002], [S-005], [S-065], [S-073], [S-082], [S-103], [S-256], [S-270].

## Security, governance, and measurement implications

Adversarial findings and incidents follow [Threat protection](../05-security-compliance-responsible-ai/threat-protection.md) and [Incident response](../05-security-compliance-responsible-ai/incident-response.md). Test evidence feeds [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md) and the QUA-L and REL-L KPIs in [Measurement](../09-measurement-kpis/kpi-catalog.md). Total cost per extension: [Optimization and unit economics](../03-licensing-and-cost/optimization-and-unit-economics.md).

## Known limitations and status

Verified 2026-11-19.

- The Agents usage report is in preview and covers declarative, SharePoint, and custom-engine agents [S-256]; usage per skill or Cowork plugin: not documented by Microsoft (verified 2026-11-19).
- Cowork audit records don't show model provider details [S-103].
- A host-side query for the installed package version: not documented by Microsoft; keep the installation record instead [S-135].
- Package update replacement and rollback: not documented by Microsoft [S-268].

## Deferred detail

- Covered in [Quality evaluation](../11-continuous-evaluation/quality-evaluation.md).
- Deferred: Certification evidence templates per tier (deepen in 04-governance-operating-model)

## Related sections

- [Extensibility overview](./index.md)
- [Release pipeline](./release-pipeline.md)
- [Extension threat model](./extension-threat-model.md)
- [Publishing and catalog](./publishing-and-catalog.md)
- [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md)
- [Incident response](../05-security-compliance-responsible-ai/incident-response.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-065] Monitor Copilot Credit spending: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-monitor-spending
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-135] Test and validate your plugin for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/validate-plugin
- [S-163] Copilot connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/overview
- [S-164] Federated connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-overview
- [S-255] Overview of the Tools page in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-tools-overview
- [S-256] Microsoft Copilot Agents Usage Report (Preview) - Microsoft 365 admin: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-agents-new
- [S-258] Customize Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-customize
- [S-268] Monitor, update, and retire your plugin or agent: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/improve-plugin
- [S-278] Agent overview in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-365-overview
- [S-270] Set Up Your Development Environment for a Microsoft 365 Copilot Plugin: https://learn.microsoft.com/en-us/plugins/prerequisites
