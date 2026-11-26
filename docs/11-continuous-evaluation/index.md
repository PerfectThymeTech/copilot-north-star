---
title: Continuous evaluation and improvement
section: 11-continuous-evaluation
status: foundation
audience: [program lead, platform owner, security and compliance reviewer, AI council, enterprise architect, maker/developer]
last-reviewed: 2026-11-25
diagram-style: reference
length-justification: Readers need the two loops, the platforms with licensing and status, the principles, the reading path, and the roles together before choosing one of the nine pages.
---

# Continuous evaluation and improvement

## Summary

Microsoft changes Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork every month, and Message center now often announces a change on launch day [S-497]. This section keeps the organization current and safe in two loops: Microsoft and vendor changes go from change intake through evaluation, a pilot or early observation, and a recorded decision to follow-through; and the organization's own agents and extensions are re-tested with test packs whenever something they depend on changes. Supporting pages cover automation, detection rule categories, process targets, and North Star revalidation. This overview routes readers to the nine pages. Copilot Studio is out of scope, and the commercial cloud is assumed. The Microsoft 365 admin center, Microsoft Agent 365, Microsoft Purview, and Microsoft Entra are covered where they enable or evidence an evaluation.

## Purpose and audience

For program leads, who run the evaluation cadence; platform owners, who triage changes and apply decisions; security and compliance reviewers, who assess risk and control coverage; the AI council, which decides escalated changes; enterprise architects, who keep models and the North Star consistent; and makers/developers, who build test packs. Workstream owners update their own pages ([process and currency](./process-and-currency.md)). Terms are in the [glossary](../12-appendix/glossary.md).

## Key considerations

### Evaluation overview: two loops at a glance

| Loop | What it covers | Pages |
|---|---|---|
| Microsoft and vendor changes | Intake, criteria, pilots, decisions, and follow-through, including model and provider changes | [Change intake](./change-intake.md), [criteria](./evaluation-criteria.md), [pilots](./pilots-and-release-timing.md), [decisions](./adoption-decisions.md), [models](./model-evaluation.md) |
| Quality of the organization's agents and extensions | Test packs and re-tests after a dependency changes; models for custom-engine agents | [Quality evaluation](./quality-evaluation.md), [models](./model-evaluation.md) |
| Supporting | Automation, detection rules, process targets, and North Star revalidation | [Automation catalog](./automation-catalog.md), [detection rules](./detection-rules.md), [process and currency](./process-and-currency.md) |

The loops meet before each decision: re-test results for affected agents and extensions reach the deciding forum before it decides. A change reaches its decision after a pilot where a scoping control exists, after early observation for a launch-day change or one first seen at rollout without one, or directly when no pilot runs first; a change announced ahead without a scoping control is then observed during rollout. Both loops feed sections 09 and 10.

### Evaluation overview: Microsoft platforms

| Platform | Role in evaluation | Licensing | Status |
|---|---|---|---|
| Microsoft 365 admin center | Message center for intake [S-222]; release preferences [S-224] and Frontier [S-223] for timing and pilots; Copilot settings [S-486], spending policies, and model templates [S-063] that scope or turn off a change | Cowork needs a Microsoft 365 Copilot license and a spending policy that selects it [S-045], [S-006] | Frontier preview (verified 2026-11-24) [S-223] |
| Microsoft Agent 365 | Registries find affected items and new agents and tools; availability and block apply decisions; the Activity tab signals re-tests [S-082], [S-255], [S-382] | Registry, governance actions, tool control, and Microsoft-built agent insights come with the Microsoft cloud subscription; risk signals, conditions-based rules, third-party insights, and the Graph registry API need Agent 365 or Microsoft 365 E7 [S-081], [S-082] | Generally available, commercial segment (verified 2026-11-24) [S-024] |
| Microsoft Purview | Audit [S-103], DLP coverage [S-101], and DSPM for AI [S-531] as control evidence; policies updated after a decision | Audit (Standard) records Copilot activity [S-103]; DSPM for AI needs auditing on and Copilot licenses, plus pay-as-you-go billing for AI apps other than Microsoft 365 Copilot [S-531] | Some DLP conditions preview (verified 2026-11-24) [S-101] |
| Microsoft Entra | Groups scope pilots; the Conditional Access target must cover a new app [S-113], [S-312] | Conditional Access needs Microsoft Entra ID P1 [S-465] | The Office 365 app group can change [S-113] |
| Microsoft Foundry | Evaluators, scheduled evaluation, and red teaming for custom-engine agents [S-510], [S-511], [S-513] | Billed to the Azure subscription [S-510] | Some evaluators preview (verified 2026-11-24) [S-510] |

Prices and plans are in [licensing and cost](../03-licensing-and-cost/index.md); configuration stays in sections [04](../04-governance-operating-model/index.md), [05](../05-security-compliance-responsible-ai/index.md), [06](../06-extensibility/index.md), [08](../08-integration-workflows/index.md), and [10](../10-roadmap-maturity/index.md).

### Evaluation overview: principles

Each principle is defined, with its adjustable defaults, on the linked home page:

1. **One evaluation record per feature** ([change intake](./change-intake.md)).
2. **Decide before the change reaches users**, or within the section 04 decision time for a launch-day change or one first seen at rollout ([adoption decisions](./adoption-decisions.md)).
3. **Off until evaluated, where a control exists** ([adoption decisions](./adoption-decisions.md)).
4. **Pilot only where a scoping control exists** ([pilots and release timing](./pilots-and-release-timing.md)).
5. **Security categories always pass 100%** ([quality evaluation](./quality-evaluation.md)).
6. **Every automated task keeps a manual fallback** ([automation catalog](./automation-catalog.md)).
7. **Link, don't restate** ([process and currency](./process-and-currency.md)).

### Evaluation overview: reading path

| Question | Page |
|---|---|
| Which Microsoft sources do we watch, and who triages them? | [Change intake](./change-intake.md) |
| How do we score a new feature? | [Evaluation criteria](./evaluation-criteria.md) |
| Who pilots a preview feature, and for how long? | [Pilots and release timing](./pilots-and-release-timing.md) |
| Who decides, and what happens after we adopt? | [Adoption decisions](./adoption-decisions.md) |
| How do we re-test our agents when a model changes? | [Quality evaluation](./quality-evaluation.md) and [model evaluation](./model-evaluation.md) |
| How do we evaluate model changes and pick models for custom-engine agents? | [Model evaluation](./model-evaluation.md) |
| Which recurring tasks are automated, and with which Microsoft APIs? | [Automation catalog](./automation-catalog.md) |
| Which AI incidents do we detect, and from which Microsoft data? | [Detection rules](./detection-rules.md) |
| How do we measure the process and keep the North Star current? | [Process and currency](./process-and-currency.md) |

### Evaluation overview: roles

| Role | Does in section 11 |
|---|---|
| Platform owner | Triages every change item; applies decisions; runs scheduled and trigger test runs |
| Program lead | Runs the cadence and pilot calendar; communicates decisions; reports targets; accountable for revalidation |
| Security and compliance reviewer | Assesses risk, controls, and legal criteria; owns security test categories, red-team sets, and detection rule categories |
| Cost owner | Checks licensing terms; assesses cost and test run costs |
| Enterprise architect | Keeps the approved model list; checks consistency |
| Maker/developer | Builds test packs and baselines; picks approved models |
| Operations and support | Runs detections; may make an emergency switch-off |
| AI council | Decides High-tier and major Microsoft changes and escalations ([adoption decisions](./adoption-decisions.md)) |
| Business-unit governance lead | Requests unit evaluations; consulted on unit-specific decisions |

## Recommendations

1. Watch the Microsoft Copilot Roadmap as the early signal, because Message center now often posts on launch day [S-497] ([change intake](./change-intake.md)).
2. Keep one evaluation record per feature, scored against the same criteria ([evaluation criteria](./evaluation-criteria.md)).
3. Keep new models, providers, Microsoft agents, and tools off until evaluated, and pilot only where a scoping control exists ([adoption decisions](./adoption-decisions.md), [pilots and release timing](./pilots-and-release-timing.md)).
4. Re-test affected agents and extensions before the deciding forum decides ([quality evaluation](./quality-evaluation.md)).
5. Hand decisions to section 10, report process targets to section 09, and keep a manual fallback behind every automated task ([process and currency](./process-and-currency.md), [automation catalog](./automation-catalog.md)).

## Diagrams

### D-11-01 – Continuous evaluation at a glance

**Tier**: generic

```mermaid
flowchart LR
  SRC["Microsoft and vendor change sources"] --> CI["Change intake and triage"]
  subgraph L1["Loop 1: Microsoft and vendor changes"]
    EV["Evaluation against the criteria"] -->|"scoping control"| PI["Pilot"]
    EV -->|"launch-day or first seen at rollout, no scoping control"| EO["Early observation"]
    EV -->|"no pilot before the decision"| DEC{"Decision"}
    PI --> DEC
    EO --> DEC
    DEC --> FT["Follow-through"]
    FT -->|"announced ahead, no scoping control"| EOR["Early observation during rollout"]
  end
  subgraph L2["Loop 2: the organization's agents and extensions"]
    TP["Test packs"] -->|"scheduled or trigger run"| RT["Re-test affected items"]
    RT --> ACT["Act on the result"]
  end
  CI --> EV
  CI -->|"change touches agent dependencies"| RT
  RT -->|"results before the decision"| DEC
  FT --> OUT["Sections 09 and 10: measures, roadmap, capability unlocks, targeted re-checks"]
  ACT --> OUT
  OUT --> NS["North Star currency: pages and registers"]
  NS -.->|"changed Microsoft fact"| CI
```

**Legend**: Rectangles are steps; the two boxes are the two loops; the diamond is the decision. Rectangles outside the boxes are the change sources, change intake, the sections that receive results, and North Star currency. Solid arrows are the flow of a change, and arrow labels name the condition of a path. The dashed arrow closes the currency loop back to intake.

**Caption**: Supports explaining how a Microsoft or vendor change and the re-tests of the organization's agents reach one decision, and where the results go.

**Description**: Microsoft and vendor change sources feed change intake and triage, which sends a change to evaluation against the criteria. From evaluation, a change reaches the decision by one of three paths: a pilot where a scoping control exists; early observation for a launch-day change or one first seen at rollout without a scoping control; or directly when no pilot runs before the decision. The decision leads to follow-through, which includes early observation during rollout for a change announced ahead without a scoping control. In the second loop, test packs run on a schedule or on a trigger, and the result of each re-test is acted on. A change that touches the dependencies of the organization's agents and extensions starts re-tests of the affected items, and their results reach the decision before it is made. Follow-through and re-test results feed sections 09 and 10 (measures, roadmap, capability unlocks, targeted re-checks), which feed North Star currency; a changed Microsoft fact returns to intake.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-118); Message center launch-day posts [S-497].

### D-11-02 – Evaluation landscape in Microsoft products

**Tier**: product-specific

![Diagram of the evaluation landscape in six boxes. Microsoft release information: the Microsoft Copilot Roadmap, Message center, and release notes and what's-new pages. Program, intake and evaluation: the platform owner, the evaluation record, the Frontier subset or pilot group, and test packs. Microsoft 365 tenant: Microsoft Entra ID, Microsoft Purview, Microsoft Agent 365, and the Microsoft 365 admin center with Copilot settings, Frontier, release preferences, spending policies, and model templates. The organization's Azure subscription: Microsoft Foundry evaluators. Program, decision and follow-through: the deciding forum, the section 10 roadmap and section 09 measures, and the North Star pages and registers. Users in Microsoft's rollout: the first users, watched through early observation. Nine numbered steps run from the release information through the platform owner and the evaluation record, with evidence from the tenant, to pilots, early observation before the decision, and re-tests, the deciding forum, the tenant controls that apply the decision, early observation during rollout after the decision, and the North Star updates. An unnumbered line runs from the evaluation record directly to the deciding forum, and dashed lines return the results from the Frontier subset or pilot group, the test packs, and the first users to the evaluation record.](./diagrams/evaluation-landscape.drawio.svg)

**Steps**:

1. The Microsoft Copilot Roadmap, Message center, and release notes announce a change; the platform owner opens a change item.
2. Triage sets the risk tier, the major change result, and the scoping control in the evaluation record.
3. Criteria are scored in the evaluation record with evidence from Microsoft Purview, Microsoft Agent 365, and Microsoft Entra ID.
4. Where a pilot runs, the Frontier subset or an Entra-scoped pilot group tests the change; a launch-day change or one first seen at rollout without a scoping control is watched through early observation of the first users before the decision. The pilot or early observation result returns to the evaluation record.
5. Affected agents and extensions are re-tested with their test packs, including Microsoft Foundry evaluators, before the change reaches users, and the results return to the evaluation record and reach the deciding forum before it decides; a change first seen at rollout is re-tested right after detection, alongside early observation.
6. The deciding forum decides; the Microsoft 365 admin center, Microsoft Agent 365, and Microsoft Purview apply the decision.
7. A change announced ahead without a scoping control is watched through early observation of the first users during rollout, after the decision; the result returns to the evaluation record.
8. Results feed the section 10 roadmap, capability unlocks, and re-checks, and the section 09 measures.
9. The North Star pages and registers are updated.

**Legend**: Boxes are boundaries; the two program boxes hold North Star records, audiences, and forums. Numbered markers follow the steps; marker 4 appears on the pilot line and on the dashed line from the first users. Unnumbered lines: the Message center and release notes lines join the step 1 line; Microsoft Entra ID and Microsoft Purview evidence joins the step 3 line; the step 6 line branches to Microsoft Purview and the Microsoft 365 admin center; the line from test packs to Microsoft Foundry marks the evaluators used for custom-engine agents; the long line from the evaluation record to the deciding forum is the direct path when no pilot runs before the decision. Dashed lines return the pilot results from the Frontier subset or pilot group, the re-test results from the test packs, and the early observation results from the first users to the evaluation record. Icons: Microsoft Entra ID from the Entra set [S-003]; Microsoft Agent 365 from the Power Platform set [S-073]; Microsoft Foundry from the Azure set [S-005]; Document Bullet List (release notes and what's-new pages), Person (platform owner), Clipboard Task List (evaluation record), People Audience (Frontier subset or pilot group), People Community (first users), Task List Square (test packs), People Team (deciding forum), Document Multiple (North Star pages and registers), and Flag (section 10 roadmap and section 09 measures) are generic Microsoft 365 glyphs [S-002]. The Microsoft Copilot Roadmap, Message center, Microsoft Purview, and the Microsoft 365 admin center have no official icon in these sets and are labeled neutral shapes. The evaluation record store and the test tool are the organization's choice.

**Caption**: Supports deciding which Microsoft products feed, evidence, and apply an evaluation decision, and where re-tests run before the decision.

**Description**: In the Microsoft release information box, the Microsoft Copilot Roadmap, Message center, and the release notes and what's-new pages announce a change, and the platform owner opens a change item (step 1). Triage sets the risk tier, the major change result, and the scoping control in the evaluation record (step 2). Microsoft Agent 365, Microsoft Entra ID, and Microsoft Purview in the Microsoft 365 tenant give the evidence for the criteria, such as registry entries, Conditional Access targets, and audit and DLP coverage (step 3). Where a scoping control exists, the Frontier subset or an Entra-scoped pilot group pilots the change; without one, early observation watches the first users in Microsoft's rollout before the decision for a launch-day change or one first seen at rollout, and the result returns to the evaluation record (step 4). Affected agents and extensions are re-tested with their test packs, with Microsoft Foundry evaluators in the organization's Azure subscription for custom-engine agents, and the results return to the evaluation record and reach the deciding forum before it decides (step 5). When no pilot runs before the decision, the evaluation record goes directly to the deciding forum. The deciding forum decides, and the Microsoft 365 admin center (Copilot settings, Frontier, release preferences, spending policies, model templates), Microsoft Agent 365, and Microsoft Purview apply the decision (step 6). For a change announced ahead without a scoping control, early observation watches the first users during rollout, after the decision, and its result returns to the evaluation record (step 7). Results feed the section 10 roadmap, capability unlocks, and targeted re-checks, and the section 09 measures (step 8), and the North Star pages and registers are updated (step 9).

**Sources**: [S-487], [S-222], [S-220], [S-221], [S-103], [S-101], [S-082], [S-113], [S-223], [S-224], [S-063], [S-087], [S-255], [S-510], [S-002], [S-003], [S-005], [S-073]; North Star design ([decision log](../12-appendix/decision-log.md), DR-118)

## Security, governance, and measurement implications

- Decisions follow section 04 [decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md) and [risk tiers](../04-governance-operating-model/risk-tiers.md); exceptions need an owner, rationale, and expiry ([exception template](../12-appendix/exception-template.md)).
- Security findings sit in the restricted part of the evaluation record; red-team sets are handled by category only; AI incidents follow [incident response](../05-security-compliance-responsible-ai/incident-response.md).
- Major Microsoft changes go to the [targeted re-check](../10-roadmap-maturity/sustain-and-revert.md), new capabilities to the [capability unlock table](../10-roadmap-maturity/capabilities-and-controls.md); the "continuous evaluation" and "model-change regression" definitions are in [stage criteria](../10-roadmap-maturity/stage-criteria.md).
- GOV-O and QUA-L measures are defined in the [KPI catalog](../09-measurement-kpis/kpi-catalog.md) and reviewed at the [monthly program review](../09-measurement-kpis/reviews-and-actions.md).

## Known limitations and status

- Message center (verified 2026-11-24): it promises at least 30 days' notice when an admin must act [S-222], yet now often posts launch-day announcements [S-497].
- Models (verified 2026-11-24): Microsoft doesn't communicate every model change [S-504]; a control to pin a model in Microsoft 365 Copilot or Copilot Chat is not documented by Microsoft.
- Deferred release (verified 2026-11-24): only features tagged Major update and Deferred feature, in the listed services [S-224], [S-499]; coverage of Copilot Chat, agents, or Cowork is not documented by Microsoft.
- Targeted release (verified 2026-11-24): no enrollment changes from November 2026; retired in January 2027 [S-500].
- Government clouds and the EU Data Boundary (verified 2026-11-24): Frontier and Deferred release aren't available in government clouds [S-223], [S-224]. The Cowork models page supports only GPT models in the EU Data Boundary [S-317], while the Claude pages announce Claude there from December 2026 and disagree on EU, EFTA, and UK defaults [S-231], [S-238] ([model evaluation](./model-evaluation.md)). Sovereign cloud differences are caveats.

## Deferred detail

- Covered in [Evaluation criteria](./evaluation-criteria.md).
- Covered in [Model evaluation](./model-evaluation.md).
- Automation of Message center intake with a ticketing tool: [ITSM integration](../08-integration-workflows/itsm-integration.md)
- Communication templates for adopted features: [Communication templates](../07-adoption-change/communication-templates.md)
- Deferred: Organization-specific evaluation calendars and forum dates (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Target architecture](../02-target-architecture/index.md)
- [Licensing and cost](../03-licensing-and-cost/index.md)
- [Governance and operating model](../04-governance-operating-model/index.md)
- [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md)
- [Extensibility](../06-extensibility/index.md)
- [Adoption and change management](../07-adoption-change/index.md)
- [Integration and workflows](../08-integration-workflows/index.md)
- [Measurement and KPIs](../09-measurement-kpis/index.md)
- [Roadmap and maturity](../10-roadmap-maturity/index.md)
- [Revalidation checklist](../12-appendix/revalidation-checklist.md)

## References

- [S-497] What's new in Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center-updates
- [S-222] Prepare for Microsoft 365 updates with Message center: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center
- [S-487] Microsoft Copilot Roadmap: https://www.microsoft.com/en-us/microsoft-365/roadmap
- [S-220] Release Notes for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/release-notes
- [S-221] What's new in Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/whats-new
- [S-224] Configure new Standard and Deferred release options for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/configure-release-options
- [S-499] Modern release options FAQ: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/release-options-faq
- [S-500] Plan for retirement of Targeted release: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/targeted-release-retirement
- [S-223] Get started with the Microsoft Frontier Program: https://learn.microsoft.com/en-us/microsoft-365/admin/manage/get-started-frontier
- [S-486] Configure Microsoft Copilot settings in the Microsoft 365 admin center: https://learn.microsoft.com/en-us/copilot/implement/configure-copilot-admin-center
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-024] Microsoft Agent 365 overview: https://learn.microsoft.com/en-us/microsoft-agent-365/overview
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-087] Agent settings in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-255] Overview of the Tools page in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-tools-overview
- [S-382] Agent details in Microsoft Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-details
- [S-103] Audit logs for Copilot and AI applications: https://learn.microsoft.com/en-us/purview/audit-copilot
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-531] Data Security Posture Management for AI (classic): https://learn.microsoft.com/en-us/purview/dspm-for-ai
- [S-113] Office 365 App in Conditional Access reference: https://learn.microsoft.com/en-us/entra/identity/conditional-access/reference-office-365-application-contents
- [S-312] Cowork network endpoints: https://learn.microsoft.com/en-us/copilot/cowork/cowork-network-endpoints
- [S-465] Conditional Access insights and reporting workbook: https://learn.microsoft.com/en-us/entra/identity/conditional-access/howto-conditional-access-insights-reporting
- [S-510] Built-in evaluators reference (Microsoft Foundry): https://learn.microsoft.com/en-us/azure/foundry/concepts/built-in-evaluators
- [S-511] Continuous and scheduled evaluation (Microsoft Foundry): https://learn.microsoft.com/en-us/azure/foundry/observability/how-to/continuous-scheduled-evaluation
- [S-513] AI Red Teaming Agent: https://learn.microsoft.com/en-us/azure/foundry/concepts/ai-red-teaming-agent
- [S-504] Understanding AI functionality and models in Microsoft Online Services: https://learn.microsoft.com/en-us/copilot/plan/ai-models-overview
- [S-317] Choose a model for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-models
- [S-231] Claude models from Anthropic in Microsoft Online Services: https://learn.microsoft.com/en-us/microsoft-365/copilot/connect-to-ai-subprocessor
- [S-238] Enable Claude models only for Copilot experiences in Microsoft 365 apps: https://learn.microsoft.com/en-us/copilot/implement/copilot-anthropic-apps
- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
