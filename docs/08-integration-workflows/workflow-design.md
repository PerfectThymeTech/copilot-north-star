---
title: Workflow design
section: 08-integration-workflows
status: foundation
audience: [business owner, enterprise architect, maker/developer]
last-reviewed: 2026-11-23
diagram-style: reference
length-justification: As the single home of the "AI prepares, the system approves" rule, the page keeps the template, an example, and the Cowork capabilities together so a design needs no other page.
---

# Workflow design

## Summary

Value comes from redesigned workflows, not isolated prompts. This page gives a seven-step method and a template for designing how Microsoft 365 Copilot, Copilot Cowork, and agents take part in a business process: AI role, pattern, change type, approval point, data hand-off, failure handling, audit evidence, and owner per step. It is the single home of the rule "AI prepares, the system approves": consequential changes in a system of record become drafts or requests that the system's own controls approve. It also lists the Cowork capabilities a step can use, with status.

## Purpose and audience

For business owners who own a process, enterprise architects who choose patterns, and makers and developers who build the steps. It covers Microsoft 365 Copilot, Copilot Chat, Cowork, and agents; Copilot Studio is out of scope.

## Key considerations

### Workflow design method

1. Map the process: steps, systems, and the business owner.
2. Assign the AI role per step: assist, act with approval, or none.
3. Pick the pattern per step from [Integration patterns](./integration-patterns.md).
4. Classify the change type: consequential or not (rule below).
5. Set approval points: the user in Cowork, or the system of record for consequential changes.
6. Design hand-offs and failures: what moves, where it's stored, retries, fallbacks, and user messages.
7. Name the audit evidence and the owner of each step.

### Workflow design approval rule

"AI prepares, the system approves" (North Star default, adjustable): for consequential changes in a system of record (for example financial postings, HR record changes, customer commitments, or any change the system's own controls require approval for), Copilot and Cowork create drafts or requests, and the system's existing approval and segregation-of-duties controls are never bypassed; the user's Cowork approval is enough only for non-consequential changes; the workflow design template is mandatory before go-live for High-tier workflows and optional for all others.

The rule applies to every workflow. For High tier, the completed template is the human approval design that [Risk tiers](../04-governance-operating-model/risk-tiers.md) requires; the autonomy policy in the [Policy framework](../04-governance-operating-model/policy-framework.md) links here.

### Workflow design with Cowork approvals

Microsoft's approval prompts support the rule but don't replace it:

- Cowork asks before it sends email, posts, or changes shared systems [S-006], [S-021]; "Don't ask again" applies to the current conversation [S-119], so a Cowork approval isn't a control for consequential changes.
- Federated connector write, update, and delete tools need user approval by default [S-164].
- Copilot asks before first sending data to an MCP or API plugin and before data-modifying operations, controlled by the MCP `readOnlyHint` and OpenAPI `x-openai-isConsequential` flags [S-257]; makers never mark a write tool read-only ([Connectors and actions](../06-extensibility/connectors-and-actions.md)).
- Microsoft's pilot charter and decision scorecard [S-284] test a Cowork workflow design before it scales.

### Workflow design template

Example rows (supplier onboarding that writes a vendor record in an ERP system), not a requirement:

| Step | AI role | Pattern | Change type | Approval point | Data hand-off | Failure handling | Audit evidence | Owner |
|---|---|---|---|---|---|---|---|---|
| 1. Gather supplier documents | Assist | Cowork delegated multi-step work | None (read) | None | Files in the session | Ask the user for missing items | CopilotInteraction record | Business owner |
| 2. Check vendor master for duplicates | Assist | Remote MCP server (Cowork connector) | None (read) | First-use prompt | Match result | HTTP 429: wait, retry; else manual check | CopilotInteraction record with plugin | Business owner |
| 3. Email the supplier a status update | Act with approval | Cowork delegated multi-step work | Non-consequential | User in Cowork | Sent email | Keep the draft; tell the user | Cowork audit | Business owner |
| 4. Create the vendor record | Act with approval | Remote MCP server (Cowork connector) | Consequential | User approves the call; record stays a draft | Draft with correlation id | No duplicates on retry; ERP down: save request, tell user | CopilotInteraction record; ERP history | Business owner |
| 5. Approve and activate the vendor | None | None (ERP workflow) | Consequential | Second person in the ERP | Approved record | ERP's own handling | ERP history | Business owner |

### Workflow design with Cowork capabilities

Cowork needs a Microsoft 365 Copilot license and an assigned usage-based billing policy [S-020]; plans are in [section 03](../03-licensing-and-cost/entitlements-and-license-planning.md).

| Capability | Use in a workflow step | Status (date) | Source |
|---|---|---|---|
| Delegated multi-step tasks with approvals | Run the steps; user approves sensitive actions | Generally available for work or school accounts (verified 2026-11-20) | [S-021], [S-006] |
| Built-in skills (Email, Scheduling, Communications) | Send updates, book meetings, draft messages | Generally available (verified 2026-11-20) | [S-021] |
| Custom skills and plugins | Domain steps or connectors ([build rules](../06-extensibility/extension-types.md)) | Up to 50 custom skills; some Microsoft plugins Frontier (verified 2026-11-20) | [S-007], [S-021] |
| Cowork connectors to remote MCP servers | Read or write in a business system | Available; confirmation prompts rolling out (verified 2026-11-20) | [S-125] |
| Local browser tasks on the user's device | Web apps without a connector | Microsoft Edge, Cowork on the web only; admin setting Cowork Browsing (verified 2026-11-20) | [S-115] |
| Model choice | Auto by default; admins can disable models | EU Data Boundary: GPT models only (verified 2026-11-20) | [S-317] |
| Credits per task | Budget each run ([credit budgeting](../03-licensing-and-cost/credit-budgeting-and-forecasting.md)) | Usage-based billing (verified 2026-11-20) | [S-006] |

### Workflow design failure handling

- **Throttling**: Microsoft Graph returns HTTP 429 with a suggested wait time [S-332]; wait, then retry a bounded number of times.
- **Time limits**: a Cowork MCP tool call must finish in under 30 seconds [S-125]; long operations return a request reference.
- **Retries and fallbacks**: retry only idempotent calls, with a correlation id; otherwise save the request or hand the step to a person.
- **User messages**: what failed, what was saved, and the next step.
- **External system fails mid-workflow**: completed steps stand; the failed step follows its fallback, and the user learns which steps finished.
- **Agent calls another agent or tool chain**: each hand-off is a template row with its own approval point and audit evidence; the multi-agent rule on [Integration patterns](./integration-patterns.md) decides production use.

### Workflow design audit evidence

- **Microsoft Purview**: CopilotInteraction records, including Cowork, name the plugin used and the resources accessed [S-103]; Cowork audit also covers skill and plugin changes and browser tasks [S-100].
- **System of record**: its draft and approval history is the evidence for consequential changes.
- **Workflow record**: the completed template, kept with the integration record ([Integration operations](./integration-operations.md)).

## Recommendations

1. Complete the template before go-live for every High-tier workflow.
2. Send every consequential change to the system of record as a draft or request.
3. Never let a Cowork approval replace a control that needs a second person.
4. Mark write tools as data-modifying, and keep tool calls under the host's time limit.
5. Pilot each design with Microsoft's charter and scorecard, with audit evidence and an owner per step.

## Diagrams

### D-08-13 – AI prepares, the system approves

**Tier**: generic

```mermaid
flowchart LR
  subgraph U["User"]
    U1["Delegates the task"]
    U2["Approves a non-consequential update"]
  end
  subgraph A["AI assistant"]
    A1["Reads data and prepares"]
    A2["Creates a draft or request"]
  end
  subgraph S["System of record"]
    S1["Draft held for approval"]
    S2["Change applied and logged"]
  end
  subgraph P["Approver"]
    P1["Approves under the system's controls"]
  end
  U1 --> A1
  A1 -- "non-consequential" --> U2
  A1 -- "consequential" --> A2
  A2 --> S1
  S1 --> P1
  P1 --> S2
```

**Legend**: Boxes are swimlanes for the user, the AI assistant, the system of record, and the approver; rectangles are activities; arrow labels give the change type.

**Caption**: Supports deciding where each step's approval happens: the user approves non-consequential changes, and the system of record approves consequential ones.

**Description**: The user delegates a task. The AI assistant reads data and prepares the work. A non-consequential update goes to the user for approval. A consequential change becomes a draft or request in the system of record, which holds it until an approver approves it under the system's own controls; the system then applies and logs the change.

**Sources**: North Star design; approval behavior [S-006], [S-119]

### D-08-14 – Workflow approvals with Copilot Cowork and a system of record

**Tier**: product-specific

![Diagram of a workflow in four boxes: a user delegates a task to Copilot Cowork in the Microsoft 365 service boundary; Cowork reads data from the ERP system through a custom integration component behind Azure API Management in the organization's Azure subscription; the user approves an update email in the Cowork approval dialog; Cowork creates a draft vendor record through the custom integration component, which waits in the ERP approval queue until an approver approves it; audit records go to Microsoft Purview and the ERP record history.](./diagrams/workflow-design.drawio.svg)

**Steps**:

1. The user delegates the task to Cowork.
2. Cowork reads data (no approval needed).
3. The user approves sending a non-consequential update.
4. Cowork creates a draft record through the custom integration component.
5. The approver approves in the system of record.
6. Audit records are written to Purview and the system history.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; dashed connectors are audit records. Icons ([icon register](../12-appendix/icon-register.md)): Azure [S-005]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558].

**Caption**: Shows which approval Cowork asks for and which approval stays in the system of record, so consequential changes keep segregation of duties.

**Description**: In the User box, a user delegates a task to Copilot Cowork in the Microsoft 365 service boundary. Cowork reads ERP data through a custom integration component behind Azure API Management in the organization's Azure subscription, with no approval. The user approves an update email in the Cowork approval dialog. Cowork then creates a draft vendor record through the same component; the draft waits in the approval queue of the system of record until an approver approves it. Cowork activity is audited in Microsoft Purview, and the ERP keeps its own record history.

**Sources**: [S-002], [S-005], [S-006], [S-103], [S-125], [S-558], [S-559]

## Security, governance, and measurement implications

- Tier: [Risk tiers](../04-governance-operating-model/risk-tiers.md); changes and recertification: [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md).
- Data protection stays in [section 05](../05-security-compliance-responsible-ai/data-protection.md); an unexpected write or misused approval goes to [Incident response](../05-security-compliance-responsible-ai/incident-response.md).
- Baseline time and quality before the pilot, and measure value with the [section 09 KPIs](../09-measurement-kpis/index.md).

## Known limitations and status

- The connectors overview still calls federated connectors read-only, while the federated connectors page documents write tools with user approval (verified 2026-11-20) [S-163], [S-164]; designs follow the latter.
- MCP-specific audit fields and agent-to-agent hand-offs in Cowork: not documented by Microsoft (verified 2026-11-20).
- Commercial cloud is assumed; in Government Community Cloud, users approve every Cowork action, including file creation (verified 2026-11-23) [S-021].

## Deferred detail

- Workflow value baselines and measures (VAL-O): [Value measurement](../09-measurement-kpis/value-measurement.md) and [KPI catalog](../09-measurement-kpis/kpi-catalog.md).
- Deferred: Workflow designs for the organization's own processes and systems (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Integration and workflows overview](./index.md)
- [Integration patterns](./integration-patterns.md)
- [Hosting architecture](./hosting-architecture.md)
- [Integration operations](./integration-operations.md)
- [Worked examples](./worked-examples.md)
- [Risk tiers](../04-governance-operating-model/risk-tiers.md)
- [Policy framework](../04-governance-operating-model/policy-framework.md)
- [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md)
- [Extension types](../06-extensibility/extension-types.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-007] Use plugins with Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugins
- [S-020] What is Microsoft Copilot?: https://learn.microsoft.com/en-us/copilot/plan/copilot-overview
- [S-021] Copilot Cowork overview: https://learn.microsoft.com/en-us/copilot/cowork/
- [S-100] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-115] Copilot Cowork local browser tasks: https://learn.microsoft.com/en-us/copilot/cowork/cowork-local-browser
- [S-119] Application card: Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/responsible-ai/copilot-cowork-application-card
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-163] Copilot connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/overview
- [S-164] Federated connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-overview
- [S-257] Confirmation prompts for MCP and API plugins for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-confirmation-prompts
- [S-284] Pilot, decide, and operate a Copilot Cowork workflow: https://learn.microsoft.com/en-us/copilot/cowork/guidance/pilot-decide-operate
- [S-317] Choose a model for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-models
- [S-332] Copilot connectors API limits: https://learn.microsoft.com/en-us/graph/connecting-external-content-api-limits
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
