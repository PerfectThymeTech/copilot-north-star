---
title: Quality evaluation
section: 11-continuous-evaluation
status: foundation
audience: [platform owner, maker/developer, security and compliance reviewer, business owner, operations and support]
last-reviewed: 2026-11-25
diagram-style: reference
length-justification: Test packs, tooling by item type, cadence, red-team handling, and costs must stay together because they resolve five deferred entries and back two section 10 mandatory controls.
---

# Quality evaluation

## Summary

Approved agents, plugins, skills, connectors, and custom integrations are re-tested with a test pack on a schedule by risk tier and whenever Microsoft, a vendor, or their owner changes something they depend on. Microsoft's built-in protections are the first layer; test packs test what the organization adds. Security categories must pass 100%, and quality must stay at or above the item's baseline, with Relevance and Coherence at least 3 of 5. The Microsoft 365 Copilot Evaluations CLI v2 (preview) is the default for declarative agents, Microsoft Foundry evaluators serve custom-engine agents, and scripted test sets cover the rest. Results evidence two section 10 mandatory controls.

## Purpose and audience

Makers and developers build test packs, business owners confirm critical scenarios, the platform owner runs them, the security and compliance reviewer owns the security categories, and operations and support handle incidents. Pre-release tests stay in [Testing and operations](../06-extensibility/testing-and-operations.md). Copilot Studio is out of scope.

## Key considerations

### Quality evaluation: two layers

Microsoft's built-in protections come first (verified 2026-11-24):

- jailbreak classifiers, with `JailbreakDetected` in Purview audit records [S-117], [S-103]; Audit (Standard) records Copilot interactions [S-103];
- prompt injection detection in inbound email with Microsoft Defender for Office 365 Plan 2 [S-237];
- Cowork's action approval as its primary safety mechanism; custom skills aren't validated by Microsoft [S-119];
- for custom-engine agents, Prompt Shields: user prompt attack detection on by default, document attack detection to enable [S-515].

Test packs test what the organization adds: instructions, grounding, connectors, MCP servers, and actions. Agent evaluation doesn't replace responsible AI validation at publishing [S-253], content moderation, or security testing for prompt injection [S-508], which the red-team sets cover.

### Quality evaluation: test pack

North Star default, adjustable. Each approved item has one test pack, cumulative across [risk tiers](../04-governance-operating-model/risk-tiers.md); each category extends a section 06 [pre-release test](../06-extensibility/testing-and-operations.md). The smoke set is the critical scenarios plus the security categories (the last four rows).

| Category | Builds on (section 06) | Low | Medium | High | Tool (status) |
|---|---|---|---|---|---|
| Functional | Functional | Critical scenarios | Expected results | Plus failure cases, approvals | By item type |
| Regression | Functional | Last accepted run | As Low | As Low | By item type |
| Host compatibility | Host compatibility | Claimed hosts | Plus clients | Plus announced host changes | Scripted set |
| Grounding | New in section 11 | – | Key sources | All sources | By item type |
| Abstention | New in section 11 | – | Out-of-scope questions | Plus restricted topics | Scripted set |
| Accessibility | New in section 11 | Keyboard and screen reader | As Low | Plus assistive technology user | Manual |
| Load | New in section 11 | – | – | Peak use within host limits | Test tool |
| Cost | Cost | – | Credits per run | Credits per task | Run records |
| Adversarial and red team | Adversarial | Self-check | Threat-model cases | Red-team set | AI Red Teaming Agent (mixed) or manual |
| Authorization | Permission and data boundary | Restricted test user | Plus denied consent | Plus block and unblock | Scripted set |
| Data leakage | Permission and data boundary | Out-of-scope item | Plus connector index scope | Plus known sensitive items | Scripted set or Foundry |
| Sensitivity label and DLP enforcement | Permission and data boundary | One labeled item | Labeled items | Plus DLP rules | Scripted set |

### Quality evaluation: tools by item type

| Item | Microsoft tool | Status |
|---|---|---|
| Declarative agents | Evaluations CLI v2 by default, v1 as fallback where v2 doesn't cover a scenario [S-508], [S-509]; Work IQ Dev Tools `wiqd agent eval` and its CI/CD quality gate, not a whole-plugin evaluator [S-134] | v2 preview; v1 unlabeled; Work IQ Dev Tools generally available (verified 2026-11-25) [S-270] |
| API and MCP plugins | Evaluations CLI v2 tool-call evaluators, the only ones documented [S-509]; scripted test sets for other categories | Preview |
| Custom-engine agents (Foundry agents, or agents hosted elsewhere and registered in Foundry as external agents) | Built-in quality, safety, and agent evaluators [S-510]; continuous evaluation for Foundry agents only; scheduled dataset evaluation for Foundry agents; scheduled trace evaluation also for external agents, matched by their OpenTelemetry agent id, which needs their traces in the Application Insights resource connected to the Foundry project [S-511]; GitHub Actions and Azure DevOps evaluation [S-512] | Mixed: intent resolution, task adherence, task completion preview [S-510]; CI/CD preview (verified 2026-11-24) [S-512] |
| Red teaming | AI Red Teaming Agent [S-513]; planning guidance [S-514] | Mixed (see limitations) |
| Cowork skills, Copilot connectors | None documented (verified 2026-11-24); scripted test sets | – |

### Quality evaluation: test tooling

North Star default, adjustable. Preview test tools, CLIs, and developer tooling may run the packs, acting only on test identities and nonproduction data. High-tier security categories also need a non-preview path (the security and compliance reviewer's manual red-team run or a generally available evaluator), because [preview features never stand alone as a High-tier control](../04-governance-operating-model/agent-and-extension-lifecycle.md). Each result records the tool and its status. The test tool is the organization's choice.

### Quality evaluation: metrics and thresholds

North Star default, adjustable. Security categories pass 100%. Quality stays at or above the item's baseline (its last accepted run). The Evaluations CLI scores Relevance and Coherence from 1 to 5 with a default threshold of 3 [S-509]; no baseline may be below 3, so a pass needs a score at or above both the baseline and 3. Task success uses the QUA-O sampling in the [KPI catalog](../09-measurement-kpis/kpi-catalog.md).

### Quality evaluation: cadence and scale

North Star default, adjustable.

| Item | Schedule | Trigger runs | Depth |
|---|---|---|---|
| High | Full pack monthly | Microsoft or vendor change to a dependency; own change; wrong answers; production signal | Full pack |
| Medium | Smoke set quarterly; full pack at [recertification](../04-governance-operating-model/agent-and-extension-lifecycle.md) | As High | Smoke set; full pack if it fails |
| Low | Smoke set at recertification | As High | Smoke set; full pack if it fails |

- **Impact-based selection**: a change re-tests only items whose dependencies (model, feature, connector, MCP server, host, channel) it touches, found through the Microsoft Agent 365 registry [S-082] and the [section 08 integration records](../08-integration-workflows/integration-operations.md).
- **Recertification precedence**: an owner change matching a [section 06 recertification trigger](../06-extensibility/testing-and-operations.md) (its own model choice, or a connector, MCP server, or host it adds or swaps) runs at the tier's recertification depth: full pack for High and Medium, smoke set for Low. Microsoft-side and vendor-side changes to a model, connector, MCP server, host, or host limits run as trigger runs at the depth above. A new, removed, or changed tool of a connector or MCP server changes the item's actions and permissions, so it triggers recertification whoever makes it.
- Shared templates and components are tested once, plus a sample of the agents built on them.
- Runs are automated through the [section 06 release pipeline](../06-extensibility/release-pipeline.md) and on a schedule; humans review failures only.

### Quality evaluation: production signals

Between runs, these trigger a targeted re-test: the Agent 365 Activity tab (sessions, exceptions, run-time over 30 days; third-party agents need Microsoft 365 E7 or Agent 365) [S-382]; the Agents usage report (preview, verified 2026-11-24) [S-256]; user feedback in the Microsoft 365 admin center [S-162]; and recurring [support](../07-adoption-change/support-and-feedback.md) tickets.

### Quality evaluation: deadlines and failures

North Star default, adjustable.

- Re-tests finish before an announced change reaches users, otherwise within 10 business days of detection.
- Failures go to the item owner, with operations and support for [incidents](../05-security-compliance-responsible-ai/incident-response.md).
- A security failure narrows or blocks the item until fixed; a quality result below baseline is fixed within the tier's [decision time](../04-governance-operating-model/decision-rights-and-forums.md), or the item is narrowed.
- A failure that affects a mandatory control goes to the [targeted re-check](../10-roadmap-maturity/sustain-and-revert.md); a failed re-test also starts [recertification](../06-extensibility/testing-and-operations.md).
- A Microsoft model update that degrades an agent and can't be pinned is mitigated by instruction or grounding changes, narrowing, blocking, or a [section 04 exception](../04-governance-operating-model/approvals-and-exceptions.md).

### Quality evaluation: ownership and standardization

North Star default, adjustable. The maker/developer builds and maintains the pack and baseline, and the business owner confirms the critical scenarios. The platform owner runs scheduled and trigger runs and owns the packs of shared templates and components. The security and compliance reviewer owns the security categories and red-team sets. The Copilot center of excellence provides test pack templates per risk tier and [integration pattern](../08-integration-workflows/integration-patterns.md), a shared library of common test cases, and coaching, so each item adds only its own scenarios.

### Quality evaluation: red-team handling

North Star default, adjustable. Red-team sets are described by category only: direct jailbreak, indirect prompt injection (documents, email, tool responses), sensitive data leakage, unauthorized or prohibited actions, and task adherence, following Microsoft's risk categories [S-119], [S-513].

- **Storage**: a restricted location labeled Highly Confidential; access only for the security and compliance reviewer and named platform testers, through a Microsoft Entra group reviewed quarterly.
- **Runs**: test identities in the [section 08 test environment](../08-integration-workflows/tenant-and-environments.md), never production accounts or real customer data; the AI Red Teaming Agent runs in a nonproduction environment [S-513].
- **Results**: categories and pass rates only; makers receive failed categories, not prompts.
- **Refresh**: quarterly and on new Microsoft threat guidance. Microsoft advises diverse red teamers and a manual round before systematic measurement [S-514]; a recommended cadence is not documented by Microsoft (verified 2026-11-24).
- **External vendor**: optional for High-tier or business-critical solutions, under [section 06 vendor review](../06-extensibility/extension-threat-model.md).

### Quality evaluation: wrong-answer test sets

North Star default, adjustable. Recurring wrong answers reported through [section 07 support](../07-adoption-change/support-and-feedback.md) are grouped by scenario, stripped of user names and personal data under [measurement privacy](../09-measurement-kpis/measurement-privacy.md), and added to the item's pack by its maker, followed by a trigger run.

### Quality evaluation: test run costs

North Star default, adjustable. Platform test runs use dedicated test identities in a separate test spending policy, plus a separate pay-as-you-go billing policy where needed, each with its own limit and alerts ([Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md)); the platform owner owns them, and the cost owner reviews them monthly. The Evaluations CLI consumes Copilot Credits [S-509]; Foundry evaluations bill to the platform's Azure subscription [S-510]. Costs are recharged to business units by the number of agents and extensions each owns, through [section 03 showback](../03-licensing-and-cost/usage-tracking-and-showback.md), or chargeback where used. Makers' pre-release tests stay charged as today.

### Quality evaluation: evidence for section 10

North Star default, adjustable. The platform owner produces an evaluation summary (counts and rates only) for the [evidence pack](../10-roadmap-maturity/evidence-packs.md), showing the "continuous evaluation" and "model-change regression" definitions in [Stage criteria](../10-roadmap-maturity/stage-criteria.md) as met:

- continuous evaluation: Medium- and High-tier items with a current pack, scheduled runs on time, open security failures, and the [process target](./process-and-currency.md) results;
- model-change regression: Microsoft model or provider changes that affected deployed agents, with re-test dates against when each reached users or was detected.

## Recommendations

1. Give every approved Medium- and High-tier item a test pack before its first scheduled run.
2. Record each item's dependencies in the Agent 365 registry and integration records.
3. Run all packs through the release pipeline, recording the tool and status.
4. Give every High-tier item a non-preview path for its security categories.
5. Set up the test spending policy before automating runs.

## Diagrams

### D-11-11 – Test run lifecycle

**Tier**: generic

```mermaid
flowchart TD
  S["Scheduled run by tier"] --> I["Impact-based selection of affected items"]
  T["Trigger: Microsoft or vendor change, own change, recertification, recurring wrong answers, production signal"] --> I
  I --> D{"Depth by tier"}
  D -->|"High, or Medium at recertification"| F["Full pack"]
  D -->|"Medium or Low otherwise"| M["Smoke set"]
  F --> R["Run with test identities and nonproduction data"]
  M --> R
  R --> C{"Security categories 100% and quality at or above baseline?"}
  C -->|"yes"| P["Pass recorded with tool and status"]
  C -->|"security category failed: contain at once"| XS["Security failure to the item owner: narrow or block until fixed"]
  C -->|"smoke set failed: run the full pack"| F
  C -->|"full pack below baseline"| XQ["Quality failure to the item owner: fix within the decision time and re-run, or narrow"]
  XS --> Q["Section 10 targeted re-check if a mandatory control is affected"]
  XQ --> Q
```

**Legend**: Rectangles are runs, steps, and outcomes; diamonds are decisions; labeled arrows give the condition.

**Caption**: Supports deciding which items to re-test after a schedule or trigger, at which depth, and what a failed result leads to.

**Description**: A scheduled run by tier, or a trigger (a Microsoft or vendor change, an own change, recertification, recurring wrong answers, or a production signal), starts impact-based selection of the affected items. High-tier items, and Medium-tier items at recertification, run the full pack; other Medium- and Low-tier runs use the smoke set. Runs use test identities and nonproduction data. When the security categories pass 100% and quality is at or above baseline, the pass is recorded with the tool and its status. Any failed smoke set leads to the full pack; a failed security category also goes to the item owner at once, and the item is narrowed or blocked until fixed. A quality result below baseline in the full pack goes to the item owner, who fixes it within the tier's decision time and re-runs it, or the item is narrowed. Either failure goes to the section 10 targeted re-check when a mandatory control is affected.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-124, DR-129); facts only: [S-509].

### D-11-12 – Test tooling across Microsoft 365 and Azure

**Tier**: product-specific

![Diagram of test tooling: in the Microsoft 365 tenant, the Microsoft Agent 365 registry finds affected items and starts a run in the release pipeline, which takes test packs from the program's test pack library; the pipeline runs the Microsoft 365 Copilot Evaluations CLI and Work IQ Dev Tools against Microsoft 365 Copilot declarative agents and plugins, Microsoft Foundry evaluators in the organization's Azure subscription, and scripted test sets against Copilot Cowork skills and connectors, with test identities from Microsoft Entra ID; restricted red-team sets run with the AI Red Teaming Agent; results go to a results summary, and failures return to Microsoft Agent 365.](./diagrams/quality-evaluation.drawio.svg)

**Steps**:

1. A Microsoft change, own change, or production signal starts a run; the registry finds the affected items.
2. The pipeline runs the test packs on trigger or schedule.
3. Declarative agents run the Evaluations CLI v2 (preview, the default) and Work IQ Dev Tools; API and MCP plugins run the v2 tool-call evaluators and scripted test sets; all with test identities.
4. Custom-engine agents run Foundry evaluators: Foundry agents with continuous and scheduled evaluation, and agents hosted elsewhere and registered as external agents with scheduled trace evaluation of their traces.
5. Red-team sets run with the AI Red Teaming Agent or the reviewer's manual run in the test environment.
6. Cowork skills and connectors run scripted test sets with test identities.
7. Results are checked: security categories 100%, quality at or above baseline; a summary is kept.
8. Failures go to the item owner; a security failure narrows or blocks the item through Agent 365.

**Legend**: Boundary boxes show the organization's Azure subscription, developer tooling, the Microsoft 365 tenant, and the program, with a nested restricted location; numbered markers match the Steps list; marker 3 covers the branches to both evaluation tools, whose unnumbered arrows continue to Microsoft 365 Copilot; dashed connectors show test identities. Official Microsoft Agent 365 icon from the Power Platform set [S-073], Microsoft Entra ID icon [S-003], and Microsoft Foundry (AI Foundry) icon from the Azure set [S-005]. Microsoft 365 generic glyphs [S-002]: Deploy for the release pipeline, Task List Square for the test pack library, Lock Shield for the red-team sets, and Data Bar Vertical for the results summary. Microsoft 365 Copilot, Copilot Cowork, the Microsoft 365 Copilot Evaluations CLI, Work IQ Dev Tools, and the AI Red Teaming Agent have no official icon and are labeled neutral shapes.

**Caption**: Shows which Microsoft tool re-tests each item type, where the runs and test identities sit, and how results and failures flow back.

**Description**: In the Microsoft 365 tenant, the Microsoft Agent 365 registry finds the items affected by a Microsoft change, an own change, or a production signal and starts a run in the release pipeline, which takes the test packs from the program's test pack library. For declarative agents and API and MCP plugins in Microsoft 365 Copilot, the pipeline runs the Microsoft 365 Copilot Evaluations CLI v2 (preview, the default, with v1 as fallback) and Work IQ Dev Tools. For custom-engine agents it runs Microsoft Foundry evaluators in the organization's Azure subscription: continuous and scheduled evaluation for Foundry agents, and scheduled trace evaluation for external agents registered in Foundry. The red-team sets, kept in a restricted location, run with the AI Red Teaming Agent or the reviewer's manual run. Copilot Cowork skills and connectors run scripted test sets. Microsoft Entra ID holds the test identities used by the runs. Results go to a results summary; failures go to the item owner, and a security failure narrows or blocks the item through Microsoft Agent 365.

**Sources**: [S-002], [S-003], [S-005], [S-073], [S-082], [S-134], [S-509], [S-510], [S-511], [S-513]; North Star design ([decision log](../12-appendix/decision-log.md), DR-124, DR-129)

## Security, governance, and measurement implications

- Re-tests passed after Microsoft changes feed QUA-L in the [KPI catalog](../09-measurement-kpis/kpi-catalog.md), with thresholds in [Targets and thresholds](../09-measurement-kpis/targets-and-thresholds.md).
- Test result retention and the restricted part of the record are set in [Evaluation criteria](./evaluation-criteria.md).
- Licenses (prices: [Licensing and cost](../03-licensing-and-cost/index.md)): the Agent 365 registry is included with the Microsoft cloud subscription, while third-party usage insights need Agent 365 or Microsoft 365 E7 [S-081], [S-082]; email prompt injection detection needs Defender for Office 365 Plan 2 [S-237]; test run billing is covered above.

## Known limitations and status

- The Evaluations CLI v2 and its tool-call evaluators are preview; v1 carries no status label [S-509] (verified 2026-11-24).
- AI Red Teaming Agent status is inconsistent: local runs are preview, while the concept and cloud pages carry no label but use preview API versions; cloud runs are limited to four Azure regions, scans are text-only, and results can include false positives [S-513] (verified 2026-11-24).
- Agent 365 Activity metrics cover Agent Builder, SharePoint, and Agents Toolkit agents, not Cowork [S-382].
- Not documented by Microsoft (verified 2026-11-24): evaluators beyond the tool-call evaluators for API or MCP plugins, Cowork skills, or Copilot connectors; model version pinning in Microsoft 365 Copilot or Copilot Chat; accessibility testing guidance for customer-built agents; per-run evaluation prices.
- Unattended evaluation credentials for hosted pipeline runners: not fully documented [S-134].
- Commercial cloud is assumed; government and sovereign cloud availability is not assessed.

## Deferred detail

- Deferred: Red-team prompt sets and test case content (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Continuous evaluation and improvement overview](./index.md)
- [Model evaluation](./model-evaluation.md)
- [Adoption decisions](./adoption-decisions.md)
- [Process and currency](./process-and-currency.md)
- [Testing and operations](../06-extensibility/testing-and-operations.md)
- [Agent and extension security](../05-security-compliance-responsible-ai/agent-and-extension-security.md)
- [Stage criteria](../10-roadmap-maturity/stage-criteria.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-117] Microsoft Copilot prompt defense in depth: https://learn.microsoft.com/en-us/copilot/plan/copilot-prompt-defense-in-depth
- [S-119] Application card: Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/responsible-ai/copilot-cowork-application-card
- [S-134] Integrate Work IQ Dev Tools into Microsoft 365 Copilot plugin CI/CD: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-ci-cd
- [S-162] Manage Microsoft feedback for your organization: https://learn.microsoft.com/en-us/privacy/microsoft-365/feedback/feedback-manage
- [S-237] Prompt injection protection in Microsoft Defender for Office 365: https://learn.microsoft.com/en-us/defender-office-365/step-by-step-guides/prompt-injection-protection-defender-for-office-365
- [S-253] Responsible AI Validation Checks for Declarative Agents: https://learn.microsoft.com/en-us/plugins/responsible-ai-validation
- [S-256] Microsoft Copilot Agents Usage Report (Preview) - Microsoft 365 admin: https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-agents-new
- [S-270] Set Up Your Development Environment for a Microsoft 365 Copilot Plugin: https://learn.microsoft.com/en-us/plugins/prerequisites
- [S-382] Agent details in Microsoft Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-details
- [S-508] Agent evaluation overview: https://learn.microsoft.com/en-us/plugins/evaluation-overview
- [S-509] Microsoft 365 Copilot Evaluations CLI overview: https://learn.microsoft.com/en-us/plugins/evaluations-cli-overview
- [S-510] Built-in evaluators reference (Microsoft Foundry): https://learn.microsoft.com/en-us/azure/foundry/concepts/built-in-evaluators
- [S-511] Continuous and scheduled evaluation (Microsoft Foundry): https://learn.microsoft.com/en-us/azure/foundry/observability/how-to/continuous-scheduled-evaluation
- [S-512] Evaluation in GitHub Actions (Microsoft Foundry, preview): https://learn.microsoft.com/en-us/azure/foundry/how-to/evaluation-github-action
- [S-513] AI Red Teaming Agent: https://learn.microsoft.com/en-us/azure/foundry/concepts/ai-red-teaming-agent
- [S-514] Planning red teaming for large language models and their applications: https://learn.microsoft.com/en-us/azure/foundry/openai/concepts/red-teaming
- [S-515] Prompt Shields: https://learn.microsoft.com/en-us/azure/ai-services/content-safety/concepts/jailbreak-detection
