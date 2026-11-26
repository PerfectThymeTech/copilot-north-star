---
title: Model evaluation
section: 11-continuous-evaluation
status: foundation
audience: [security and compliance reviewer, enterprise architect, AI council, platform owner, maker/developer]
last-reviewed: 2026-11-25
diagram-style: reference
length-justification: The page is the single home of the model and provider checks, the approved model list, the selection criteria, and the retirement lead time, and keeps them with the Microsoft model controls, lifecycle facts, and source inconsistencies a reviewer needs to evaluate one model change from one page.
---

# Model evaluation

## Summary

This page is the home of four North Star defaults: the model and provider checks, the approved model list, the selection criteria for custom-engine agents, and the retirement lead time. Microsoft changes the models behind Microsoft 365 Copilot and Copilot Cowork without always announcing them, and no admin control to pin a model is documented. The organization controls providers through the AI providers setting and Cowork models through model templates on spending policies. A new model provider is a major Microsoft change, so the AI council decides it. For custom-engine agents, the maker/developer picks a model from the approved model list, which the enterprise architect keeps and reviews quarterly. When a model retires, its replacement is evaluated and the agent re-tested at least 30 days before the retirement date.

## Purpose and audience

The security and compliance reviewer runs the data handling, residency, and contractual checks; the platform owner applies the provider setting and model templates; the AI council decides new providers ([Decision rights and forums](../04-governance-operating-model/decision-rights-and-forums.md)); the enterprise architect keeps the approved model list; the maker/developer selects and re-tests models. Copilot Studio is out of scope. Commercial cloud is assumed; in the EU Data Boundary only GPT models are supported for Cowork [S-317], and government cloud differences are caveats.

## Key considerations

### Model evaluation: model and provider checks

North Star default, adjustable. Every model or provider change gets these checks in its evaluation record ([Evaluation criteria](./evaluation-criteria.md)), whether it comes from a post, a notice, or an observed change.

| Check | Copilot and Cowork | Custom-engine agents | Source |
|---|---|---|---|
| Data handling and residency | Processor role and EU Data Boundary status against [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md) | Deployment type within the approved region | [S-231], [S-504], [S-517] |
| Contractual | New AI subprocessors get 30 days' notice and can be disabled until 6 months after notice | Provider terms | [S-503] |
| Control | AI providers setting, scoped to users or groups; Cowork model templates per spending policy | Approved model list | [S-231], [S-063] |
| Regression of affected agents | Items depending on the model, found by impact-based selection ([Quality evaluation](./quality-evaluation.md)) | The agent's test pack before switching | North Star design |
| Communication | [Adoption decisions](./adoption-decisions.md) | Item owner and users, as above | North Star design |

### Model evaluation: Microsoft model controls

- Not every model change is announced. Message center is used when a change needs admin action, affects contractual, compliance, security, privacy, or data processing commitments, or is a significant service change [S-504]. Scheduled runs and production signals cover the rest; mitigations for a degrading model update are on [Quality evaluation](./quality-evaluation.md).
- A control to choose or pin a model or version in Microsoft 365 Copilot or Copilot Chat is not documented by Microsoft (verified 2026-11-24).
- A model change that no admin control can turn off or limit is decided as accept and prepare ([Adoption decisions](./adoption-decisions.md)): affected agents are re-tested, the mitigations on [Quality evaluation](./quality-evaluation.md) apply, and users are told.
- Admins turn providers on or off in the AI providers setting [S-504]; for Anthropic, AI Administrators or Global Administrators can assign access to users or Microsoft Entra security groups [S-231]. Independent processors aren't used until an admin enables them [S-504].
- Cowork: admins can disable models tenant-wide, model templates set the models each spending policy allows (at least two), and "Auto" picks from the remaining models [S-317], [S-063]. Whether new models join customized templates automatically is not documented by Microsoft (verified 2026-11-24).
- Inconsistencies (verified 2026-11-24): for Claude in the EU, EFTA, and UK, one page says disabled by default [S-231], another that the apps-only option is on by default for tenants created after 25 March 2026 and that on 9 December 2026 a tenant with no selection becomes "All users" [S-238], and the Cowork models page still lists only GPT models in the EU Data Boundary [S-317]. The Anthropic setting "can be scoped" to users or groups [S-006], yet model settings "are tenant-wide" [S-045], while model templates scope Cowork models per policy [S-063]. The Cowork application card lists older Claude versions than the Cowork models page [S-119], [S-317].

### Model evaluation: new providers

A new model provider behind Copilot or Cowork is a major Microsoft change under the [section 10 test](../10-roadmap-maturity/sustain-and-revert.md), so the AI council decides it. [Adoption decisions](./adoption-decisions.md) keeps new providers off until evaluated and pilots a new Cowork model in a pilot policy's model template. Section 05 keeps Anthropic models on as its [North Star default](../05-security-compliance-responsible-ai/compliance-and-privacy.md), not re-decided here.

- Edge case: a model provider or subprocessor change triggers the major change test, with residency, contractual, and [works council](../07-adoption-change/change-management.md) checks.

### Model evaluation: approved model list

North Star default, adjustable. The enterprise architect keeps the approved model list for custom-engine agents and reviews it quarterly. The maker/developer picks a model from it and records an evaluation against the selection criteria. A model or provider not on the list needs a security and compliance review and a decision by the agent's [risk tier](../04-governance-operating-model/risk-tiers.md). Hosting and regions stay in [Hosting architecture](../08-integration-workflows/hosting-architecture.md).

### Model evaluation: selection criteria

North Star default, adjustable.

| Criterion | What to check | Microsoft source |
|---|---|---|
| Quality | Foundry quality evaluators on the item's test pack; leaderboards (preview) only as a first filter | [S-510], [S-518] |
| Safety | Foundry safety evaluators; Prompt Shields, with document attack detection turned on | [S-510], [S-515] |
| Cost | Cost benchmarks; usage against the [section 03](../03-licensing-and-cost/index.md) forecast | [S-518] |
| Latency | Throughput benchmarks; measured response time against the tier service level | [S-518] |
| Data residency | Global (any Azure region), Data Zone (US, EU, or APAC), or Standard and Regional (customer geography) | [S-517] |
| Provider terms | Terms, processor role, and data retention, reviewed by the security and compliance reviewer | North Star design |
| Lifecycle | The model's own retirement date and the deployment's version upgrade policy | [S-516], [S-519] |

Lifecycle facts (verified 2026-11-24): generally available models are generally supported 18 months, Anthropic, DeepSeek, Fireworks, and Mistral generally available models 12 months, and models from Grok 4.7 onward at least six months; retirement notice is at least 60 days for generally available and 30 days for preview models; Global, Data Zone, and Standard deployments are upgraded automatically, Provisioned deployments aren't; emergency retirement with shorter notice is possible [S-516]. Azure OpenAI gives at least two weeks' notice before a new default version [S-519]. Each model's own lifecycle date is checked when it joins the list.

The evaluation method runs the item's test pack ([Quality evaluation](./quality-evaluation.md)) with Foundry evaluators against the candidate model in the [test environment](../08-integration-workflows/tenant-and-environments.md), compared with the current baseline. Foundry evaluations bill to the Azure subscription [S-510]; custom-engine agent hosting is an extra cost [S-263].

### Model evaluation: retirement lead time

North Star default, adjustable. When a model version's retirement is announced, the replacement is evaluated and the agent re-tested at least 30 days before the retirement date, or within 10 business days of the notice when the notice is shorter. The 60-day notice for generally available models leaves time for this [S-516].

## Recommendations

1. Keep Cowork spending policies on customized model templates so a new model reaches only the pilot group first ([Adoption decisions](./adoption-decisions.md)).
2. Record each approved model's retirement date, deployment type, region, and upgrade policy on the list.
3. Route Foundry retirement notices to the enterprise architect and item owners; Microsoft sends them to subscription owners [S-516], or owners and contributors [S-519] (inconsistency, verified 2026-11-24).
4. Start replacement evaluations from the recorded retirement dates; Microsoft advises not to wait for a named replacement [S-516].

## Diagrams

### D-11-13 – Model and provider change flow

**Tier**: generic

```mermaid
flowchart TD
  N["Notice or observed model change"] --> P{"New provider?"}
  P -->|"yes"| M["Major Microsoft change: AI council decides"]
  P -->|"no"| T["Decision maker by risk tier"]
  M --> S["Provider setting off, scoped to a pilot group"]
  S --> C["New model only in the pilot policy's model template, where a control exists"]
  T --> K{"Admin control to turn it off or limit it?"}
  K -->|"yes"| C
  K -->|"no"| AP["Accept and prepare: affected agents re-tested, mitigations, communication"]
  C --> R["Affected agents re-tested"]
  R --> D{"Decision"}
  D -->|"adopt"| PT["Production model templates updated"]
  D -->|"decline"| X["Model or provider stays off"]
  L["Approved model list"] --> E["Evaluation against the selection criteria"]
  E --> A["Custom-engine agent in production"]
  A --> RN["Retirement notice"]
  RN --> RP["Replacement evaluated and agent re-tested at least 30 days ahead, or within 10 business days of a shorter notice"]
  RP --> L
```

**Legend**: Rectangles are steps and outcomes; diamonds are decisions; labeled arrows give the condition or decision option.

**Caption**: Supports deciding who decides a model or provider change, which control keeps it limited, and when a custom-engine agent's model replacement must be evaluated.

**Description**: A notice or an observed model change is checked for a new provider. A new provider is a major Microsoft change that the AI council decides, and it stays off at the provider setting, scoped to a pilot group; other model changes go to the decision maker for their risk tier. Where a control exists, the new model is added only to the pilot policy's model template, and the affected agents are re-tested. On adopt, the production model templates are updated; on decline, the model or provider stays off. A model change that no admin control can turn off or limit is accepted and prepared for: the affected agents are re-tested, mitigations from Quality evaluation are applied, and users are told. For custom-engine agents, a model from the approved model list is evaluated against the selection criteria before production; a retirement notice starts the replacement evaluation, the replacement is evaluated and the agent re-tested at least 30 days ahead, or within 10 business days of a shorter notice, and the list is updated.

**Sources**: North Star design ([decision log](../12-appendix/decision-log.md), DR-125); no product facts.

### D-11-14 – Model controls in Microsoft 365 and Microsoft Foundry

**Tier**: product-specific

![Diagram of model controls: a Data Protection Addendum subprocessor notice reaches the AI providers setting in the Microsoft 365 admin center, which keeps a new provider off and scopes it to a pilot group in Microsoft Entra ID; a new Cowork model is added only to the pilot spending policy's model template, which feeds the Copilot Cowork model selector for pilot users; affected agents are re-tested with their test packs, the AI council decides, and the production model templates are updated; in the organization's Azure subscription, a custom-engine agent uses a Foundry Models or Azure OpenAI deployment chosen from the approved model list, and a retirement notice goes to the enterprise architect, who starts the replacement evaluation and updates the list.](./diagrams/model-evaluation.drawio.svg)

**Steps**:

1. A subprocessor notice gives 30 days before a new provider is used.
2. The new provider stays off at the provider setting, scoped to the pilot group.
3. A new Cowork model is added only to the pilot policy's model template.
4. Affected agents are re-tested with their test packs.
5. The AI council decides a new provider as a major Microsoft change.
6. After the evaluation passes, the production model templates are updated.
7. A custom-engine agent uses a model from the approved model list, deployed in Foundry.
8. A retirement notice starts the replacement evaluation; the replacement is evaluated and the agent re-tested at least 30 days before retirement, or within 10 business days of a shorter notice; the enterprise architect updates the list quarterly.

**Legend**: Boundary boxes show Microsoft contracts, the Microsoft 365 tenant with the Microsoft 365 admin center, the organization's Azure subscription, and the program; numbered markers match the Steps list, and marker 7 appears on two connectors; unnumbered arrows continue the step before them. Official Microsoft Entra ID icon [S-003]; official Azure icons for Foundry Models and Azure OpenAI [S-005]. Microsoft 365 generic glyphs [S-002]: Document Key for the subprocessor notice, Settings for the AI providers setting, Document Multiple for model templates, Task List Square for test packs, People Team for the AI council, Document Bullet List for the approved model list, Person for the enterprise architect, and Bot for the custom-engine agent. The Microsoft 365 admin center and Copilot Cowork have no official icon: the admin center is a labeled boundary box, and the Cowork model selector is a labeled neutral shape.

**Caption**: Shows which Microsoft control keeps a new model or provider limited until evaluated, and where custom-engine agent models are selected, deployed, and replaced.

**Description**: A Data Protection Addendum subprocessor notice gives 30 days before a new provider is used. In the Microsoft 365 admin center, the AI providers setting keeps the new provider off, scoped to a pilot group in Microsoft Entra ID. A new Cowork model is added only to the pilot spending policy's model template, which offers it in the Copilot Cowork model selector to pilot users. Affected agents are re-tested with their test packs, and the AI council decides a new provider as a major Microsoft change; after the evaluation passes, the production model templates are updated. In the organization's Azure subscription, a custom-engine agent uses a model from the approved model list, deployed in Foundry Models or Azure OpenAI. A retirement notice reaches the enterprise architect, who starts the replacement evaluation and updates the approved model list.

**Sources**: [S-002], [S-003], [S-005], [S-503], [S-231], [S-063], [S-317], [S-516], [S-517]; North Star design ([decision log](../12-appendix/decision-log.md), DR-125)

## Security, governance, and measurement implications

- Re-tests after Microsoft model or provider changes are the evidence for the section 10 "model-change regression" definition ([Stage criteria](../10-roadmap-maturity/stage-criteria.md)); [Quality evaluation](./quality-evaluation.md) explains how to produce it.
- Security findings sit in the restricted part of the evaluation record ([Evaluation criteria](./evaluation-criteria.md)).
- Licensing: Cowork needs a Microsoft 365 Copilot license and a spending policy that selects Cowork [S-045], [S-006]; prices: [Licensing and cost](../03-licensing-and-cost/index.md).

## Known limitations and status

- Model pinning in Microsoft 365 Copilot, and whether new Cowork models are on by default, are not documented by Microsoft (verified 2026-11-24); scheduled runs and the weekly template check ([Adoption decisions](./adoption-decisions.md)) compensate.
- Model leaderboards and some Foundry agent evaluators are preview [S-518], [S-510] (verified 2026-11-24).
- The Claude settings for the EU, EFTA, and UK change on 9 December 2026 (scheduled, verified 2026-11-24) [S-238]; re-check them after that date.

## Deferred detail

- Deferred: Organization-specific approved model list and model deployments (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Continuous evaluation and improvement overview](./index.md)
- [Adoption decisions](./adoption-decisions.md)
- [Quality evaluation](./quality-evaluation.md)
- [Evaluation criteria](./evaluation-criteria.md)
- [Hosting architecture](../08-integration-workflows/hosting-architecture.md)
- [Extension types](../06-extensibility/extension-types.md)
- [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md)
- [Sustain, re-check, and revert](../10-roadmap-maturity/sustain-and-revert.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-045] Determine access controls for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-access
- [S-063] Managing AI experiences enabled by usage-based billing: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-manage-copilot-credits
- [S-119] Application card: Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/responsible-ai/copilot-cowork-application-card
- [S-231] Claude models from Anthropic in Microsoft Online Services: https://learn.microsoft.com/en-us/microsoft-365/copilot/connect-to-ai-subprocessor
- [S-238] Enable Claude models only for Copilot experiences in Microsoft 365 apps: https://learn.microsoft.com/en-us/copilot/implement/copilot-anthropic-apps
- [S-263] Custom Engine Agents for Microsoft 365: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/overview-custom-engine-agent
- [S-317] Choose a model for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-models
- [S-503] Microsoft Products and Services Data Protection Addendum: https://www.microsoft.com/licensing/docs/view/Microsoft-Products-and-Services-Data-Protection-Addendum-DPA
- [S-504] Understanding AI functionality and models in Microsoft Online Services: https://learn.microsoft.com/en-us/copilot/plan/ai-models-overview
- [S-510] Built-in evaluators reference (Microsoft Foundry): https://learn.microsoft.com/en-us/azure/foundry/concepts/built-in-evaluators
- [S-515] Prompt Shields: https://learn.microsoft.com/en-us/azure/ai-services/content-safety/concepts/jailbreak-detection
- [S-516] Foundry Models lifecycle and support policy: https://learn.microsoft.com/en-us/azure/foundry/openai/concepts/model-retirements
- [S-517] Deployment types for Microsoft Foundry Models: https://learn.microsoft.com/en-us/azure/foundry/foundry-models/concepts/deployment-types
- [S-518] Model leaderboards in Microsoft Foundry (preview): https://learn.microsoft.com/en-us/azure/foundry/concepts/model-benchmarks
- [S-519] Model versions in Microsoft Foundry Models: https://learn.microsoft.com/en-us/azure/foundry/foundry-models/concepts/model-versions
