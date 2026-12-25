# Contributing to the North Star documentation

This page explains where content belongs, which conventions apply, and how later specs extend the documentation. The authoritative rules are the [constitution](../.specify/memory/constitution.md) and the structure contracts in `specs/001-north-star-docs-foundation/contracts/`.

## Ownership and one home per topic

Each topic has exactly one home section. Other sections link to it instead of repeating it. If a topic seems to fit two sections, put the explanation in the one that decides or owns it and link from the other.

A change that adds, renames, or removes a building block, realizing product, or integration path in sections 03 to 11 updates the section 02 catalog and diagrams in the same change.

### Topic lookup

| Sample topic | Home section |
|---|---|
| Which products and clouds are covered | [01 Vision and scope](./01-vision-and-scope/index.md) |
| Program vision, strategic objectives, and guiding principles | [01 Vision and scope](./01-vision-and-scope/index.md) |
| Where each role starts reading | [01 Vision and scope](./01-vision-and-scope/index.md) |
| Architecture overview | [02 Target architecture](./02-target-architecture/index.md) |
| Architecture principles and decisions | [02 Context and capabilities](./02-target-architecture/context-and-capabilities.md) |
| Components and building blocks | [02 Logical architecture](./02-target-architecture/logical-architecture.md) |
| Microsoft products, licensing baseline, and quality attributes | [02 Solution architecture](./02-target-architecture/solution-architecture.md) |
| Integration paths | [02 Integrations](./02-target-architecture/integrations.md) |
| Dependencies and building blocks by stage | [02 Dependencies and maturity](./02-target-architecture/dependencies-and-maturity.md) |
| Trust boundaries and security flows | [02 Data, identity, and security flows](./02-target-architecture/data-identity-security-flows.md) |
| Program functions | [02 Operations, governance, and adoption](./02-target-architecture/operations-governance-adoption.md) |
| Who gets a Microsoft 365 Copilot license | [03 Entitlements and license planning](./03-licensing-and-cost/entitlements-and-license-planning.md) |
| Purchasing channels, bundles, and Microsoft Agent 365 licensing | [03 Purchasing and bundles](./03-licensing-and-cost/purchasing-and-bundles.md) |
| License reclamation and reassignment | [03 License lifecycle](./03-licensing-and-cost/license-lifecycle.md) |
| Copilot Credit forecasting and funding | [03 Credit budgeting and forecasting](./03-licensing-and-cost/credit-budgeting-and-forecasting.md) |
| Spending policies, limits, and credit requests | [03 Spending policy patterns](./03-licensing-and-cost/spending-policy-patterns.md) |
| Showback and cost reports | [03 Usage tracking and showback](./03-licensing-and-cost/usage-tracking-and-showback.md) |
| Cost optimization and unit cost | [03 Optimization and unit economics](./03-licensing-and-cost/optimization-and-unit-economics.md) |
| Governance bodies, AI council charter, and operating model choice | [04 Operating model](./04-governance-operating-model/operating-model.md) |
| Who is accountable for each governance activity, and forum cadences | [04 Decision rights and forums](./04-governance-operating-model/decision-rights-and-forums.md) |
| Policy catalog, risk appetite, and scope decision rules | [04 Policy framework](./04-governance-operating-model/policy-framework.md) |
| Risk tiers and who approves each tier | [04 Risk tiers](./04-governance-operating-model/risk-tiers.md) |
| Who approves a plugin for broad publication; ownerless agents; Microsoft Agent 365 inventory and lifecycle | [04 Agent and extension lifecycle](./04-governance-operating-model/agent-and-extension-lifecycle.md) |
| Who decides on oversharing remediation | [04 Data governance oversight](./04-governance-operating-model/data-governance-oversight.md) |
| Approval workflow, separation of duties, and exceptions | [04 Approvals and exceptions](./04-governance-operating-model/approvals-and-exceptions.md) |
| Governance reviews and recertification | [04 Monitoring and improvement](./04-governance-operating-model/monitoring-and-improvement.md) |
| Security controls required before the pilot, per risk tier | [05 Control baseline](./05-security-compliance-responsible-ai/control-baseline.md) |
| Access defaults, devices and Cowork browser tasks | [05 Identity and access](./05-security-compliance-responsible-ai/identity-and-access.md) |
| Conditional Access policies, agent coverage, admin roles, Privileged Identity Management and consent | [05 Identity baseline](./05-security-compliance-responsible-ai/identity-baseline.md) |
| Teams meeting, event and calling policy values for Copilot, their populations and assignment | [05 Teams policy baseline](./05-security-compliance-responsible-ai/teams-meeting-policy-baseline.md) |
| Security checks for agents, plugins, and MCP servers | [05 Agent and extension security](./05-security-compliance-responsible-ai/agent-and-extension-security.md) |
| Sensitivity labels, DLP, Cowork Purview gaps, shadow AI | [05 Data protection](./05-security-compliance-responsible-ai/data-protection.md) |
| Oversharing remediation per rollout wave | [05 Oversharing remediation](./05-security-compliance-responsible-ai/oversharing-remediation.md) |
| SharePoint controls and site remediation runbook | [05 SharePoint oversharing controls](./05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md#site-remediation-runbook) |
| Prompt injection, jailbreak, and AI threat detection | [05 Threat protection](./05-security-compliance-responsible-ai/threat-protection.md) |
| AI incident severity, targets, and containment | [05 Incident response](./05-security-compliance-responsible-ai/incident-response.md) |
| Audit, retention, residency, and regulatory mapping | [05 Compliance and privacy](./05-security-compliance-responsible-ai/compliance-and-privacy.md) |
| Responsible AI principles and impact assessment | [05 Responsible AI](./05-security-compliance-responsible-ai/responsible-ai.md) |
| Skill versus plugin versus agent; custom-engine agents | [06 Extension types](./06-extensibility/extension-types.md) |
| Skill, plugin, and declarative agent authoring rules and manifests | [06 Build standard](./06-extensibility/build-standard.md) |
| Releasing a plugin or agent through a pipeline; rollback | [06 Release pipeline](./06-extensibility/release-pipeline.md) |
| Connecting a line-of-business system; MCP server hosting and authentication | [06 Connectors and actions](./06-extensibility/connectors-and-actions.md) |
| Threat model, red-team depth, and vendor review for extensions | [06 Extension threat model](./06-extensibility/extension-threat-model.md) |
| Publishing extensions, finding approved extensions, the catalog, user-shared plugins, retirement | [06 Publishing and catalog](./06-extensibility/publishing-and-catalog.md) |
| Testing extensions, monitoring signals, and when to recertify | [06 Testing and operations](./06-extensibility/testing-and-operations.md) |
| Who may build which extension; Agent Builder sharing; templates | [06 Maker enablement](./06-extensibility/maker-enablement.md) |
| Plan rollout waves, readiness, and the organization-wide launch | [07 Adoption strategy](./07-adoption-change/adoption-strategy.md) |
| Persona scenarios and approved agents to promote | [07 Personas and scenarios](./07-adoption-change/personas-and-scenarios.md) |
| Training per role, the Cowork module, and Copilot Academy | [07 Training curriculum](./07-adoption-change/training-curriculum.md) |
| Champion network size, recognition, and the Frontier subset | [07 Champions and community](./07-adoption-change/champions-and-community.md) |
| Stakeholders, manager briefing, and progress reporting | [07 Change management](./07-adoption-change/change-management.md) |
| License review and reclamation notices; organizational message roles | [07 Communication templates](./07-adoption-change/communication-templates.md) |
| Support targets and feedback triage | [07 Support and feedback](./07-adoption-change/support-and-feedback.md) |
| In-product feedback to Microsoft defaults | [05 Control baseline](./05-security-compliance-responsible-ai/control-baseline.md) |
| Measuring adoption, reporting privacy, and re-enablement | [07 Measuring adoption](./07-adoption-change/measuring-adoption.md) |
| Integration architecture and North Star integration principles | [08 Integration and workflows](./08-integration-workflows/index.md) |
| Choose an integration pattern | [08 Integration patterns](./08-integration-workflows/integration-patterns.md) |
| Reference designs per system category | [08 Reference designs](./08-integration-workflows/reference-designs.md) |
| Multi-Geo, data residency, and test environments | [08 Tenant and environments](./08-integration-workflows/tenant-and-environments.md) |
| Multi-Geo add-on licensing | [03 Purchasing and bundles](./03-licensing-and-cost/purchasing-and-bundles.md) |
| Proxy, endpoints, and blocking unapproved AI apps | [08 Network runbook](./08-integration-workflows/network-runbook.md) |
| Tenant restrictions, named locations and identity readiness checks | [08 Identity runbook](./08-integration-workflows/identity-runbook.md) |
| Workflow design and approvals | [08 Workflow design](./08-integration-workflows/workflow-design.md) |
| Hosting MCP servers and custom-engine agents | [08 Hosting architecture](./08-integration-workflows/hosting-architecture.md) |
| Integration inventory and service levels | [08 Integration operations](./08-integration-workflows/integration-operations.md) |
| Service desk, Message center, and containment | [08 ITSM integration](./08-integration-workflows/itsm-integration.md) |
| Worked examples per persona and industry | [08 Worked examples](./08-integration-workflows/worked-examples.md) |
| KPI definitions and source of record | [09 KPI catalog](./09-measurement-kpis/kpi-catalog.md) |
| KPI sets, thresholds, and status | [09 Targets and thresholds](./09-measurement-kpis/targets-and-thresholds.md) |
| Baselines and value studies | [09 Value measurement](./09-measurement-kpis/value-measurement.md) |
| Reviews, corrective action, and gate hold | [09 Reviews and actions](./09-measurement-kpis/reviews-and-actions.md) |
| Measurement data sources and roles | [09 Data sources](./09-measurement-kpis/data-sources.md) |
| Measurement data store and cost pipeline | [09 Measurement data foundation](./09-measurement-kpis/measurement-data-foundation.md) |
| Measurement privacy | [09 Measurement privacy](./09-measurement-kpis/measurement-privacy.md) |
| Reporting views and dashboards | [09 Reporting views](./09-measurement-kpis/reporting-views.md) |
| Stage gate criteria and evidence clauses | [10 Stage criteria](./10-roadmap-maturity/stage-criteria.md) |
| Maturity assessment and placement | [10 Maturity assessment](./10-roadmap-maturity/maturity-assessment.md) |
| Gate decisions and conditions | [10 Gate reviews](./10-roadmap-maturity/gate-reviews.md) |
| Evidence pack templates | [10 Evidence packs](./10-roadmap-maturity/evidence-packs.md) |
| Roadmap, workstreams, and horizons | [10 Roadmap planning](./10-roadmap-maturity/roadmap-planning.md) |
| When a capability can be turned on | [10 Capabilities and controls](./10-roadmap-maturity/capabilities-and-controls.md) |
| Business units, regions, and integration rollout | [10 Federation](./10-roadmap-maturity/federation.md) |
| Re-checks and reverts | [10 Sustain and revert](./10-roadmap-maturity/sustain-and-revert.md) |
| Microsoft sources and change triage | [11 Change intake](./11-continuous-evaluation/change-intake.md) |
| Evaluation record and scoring | [11 Evaluation criteria](./11-continuous-evaluation/evaluation-criteria.md) |
| Pilots, scoping controls, and release timing | [11 Pilots and release timing](./11-continuous-evaluation/pilots-and-release-timing.md) |
| Adoption decisions and follow-through | [11 Adoption decisions](./11-continuous-evaluation/adoption-decisions.md) |
| Test packs and re-tests for agents and extensions | [11 Quality evaluation](./11-continuous-evaluation/quality-evaluation.md) |
| Model and provider changes, and model selection | [11 Model evaluation](./11-continuous-evaluation/model-evaluation.md) |
| Automation of recurring program tasks | [11 Automation catalog](./11-continuous-evaluation/automation-catalog.md) |
| Detection rules for AI incidents | [11 Detection rules](./11-continuous-evaluation/detection-rules.md) |
| Evaluation process targets and North Star revalidation | [11 Process and currency](./11-continuous-evaluation/process-and-currency.md) |
| Term definitions and canonical role names | [Glossary](./12-appendix/glossary.md) |
| Which sources were verified and when | [Source register](./12-appendix/source-register.md) |
| Why a design or terminology decision was made | [Decision log](./12-appendix/decision-log.md) |

## Conventions

- **Section pages (01–11)** follow `specs/001-north-star-docs-foundation/contracts/section-page.md`: front matter, then Summary, Purpose and audience, Key considerations, Recommendations, Diagrams, Security, governance, and measurement implications, Known limitations and status, Deferred detail, Related sections, and References. Aim for about one to two pages. Additional pages inside a section folder (for example `docs/03-licensing-and-cost/license-lifecycle.md`) follow the same contract (`specs/002-licensing-cost-management/contracts/section-subpage.md`) and link back to the section page. Aim for 400–900 words; a page may go above 900 words only with a one-sentence `length-justification` in its front matter stating the added value, which the validator reports as an accepted note.
- **Recommendations stay short** and focused on the core action. Add a one-sentence note on assumptions, trade-offs, alternatives, or cost only where it is material.
- **Diagrams**: every content section has one generic diagram (inline Mermaid) and one product-specific diagram (`.drawio.svg` with uncompressed XML). Each has an id `D-<section>-<nn>`, a legend, a caption stating the decision it supports, a text description, and sources. List each diagram once in the [diagram index](./12-appendix/diagram-index.md). Pages with `diagram-style: reference` in the front matter use the reference-architecture style (titled boundary boxes, numbered steps) and need a numbered **Steps** list below each product-specific diagram.
- **Icons**: every product, feature, and concept in a product-specific diagram shows the one icon the [icon register](./12-appendix/icon-register.md) assigns, unmodified (no cropping, flipping, rotating, recoloring, or distortion), with its label beside it. Icons are chosen in this order:
  1. the product's icon from an official Microsoft icon set;
  2. the product's official Microsoft logo, or its product family's, as a logo exception; a named Microsoft product with no icon and no usable logo shows its own distinct glyph and stays on the revalidation checklist;
  3. for a feature, a fitting glyph;
  4. for a named third-party product or vendor, its logo symbol where its guidelines allow;
  5. otherwise, the glyph of the item's concept type.

  Glyphs come from the Microsoft 365 architecture glyphs, then Fluent UI System Icons. Every register row has its own icon; family logos are the only shared icons. Add a row before using a new icon; logos also need a decision record (for example DR-142). Placeholders (white dashed boxes) are allowed only for names on the register's exception list, and the validator enforces this. Icon files are never committed: keep them in the ignored `docs/assets/icons/` folder, and embed only the icons a diagram uses.
- **Citations and status labels**: cite product claims with a source id `[S-nnn]` from the [source register](./12-appendix/source-register.md), prefer Microsoft Learn, and label preview, limited, or regional items with status and verification date. Commercial cloud is assumed.
- **Terminology**: use the names in the [glossary](./12-appendix/glossary.md). Use "declarative agent". Copilot Studio is out of scope and appears only in scope statements or short factual notes in the appendix.
- **Components and roles**: use the glossary's component and role names. Each component shown in a diagram has a row in the [traceability view](./12-appendix/traceability.md).
- **Exceptions** use the [exception template](./12-appendix/exception-template.md): every exception has an owner, a rationale, and an expiry.
- **Confidentiality**: no secrets, tenant identifiers, customer data, or non-public information.
- **Researcher's draft** (`docs/reference/`) is input only and is never committed. Where it differs from official sources, official sources win and the difference goes in the decision log.
- **Landing page**: the root [README](../README.md) repeats section 01's vision and scope sentences word for word, the five objective names (as link titles) with their D-01-01 short forms, and section 02's component names; its banner carries the Copilot logo as a logo exception (DR-140). A change to any of them updates the README in the same pull request; the validator fails when the README's links or images break, its sentences or objective names drift from section 01, it stops naming a glossary component, or it exceeds 200 words. The closing *How this repository is built* section (the delivery process, Discussions, contributing, security, and changelog links) isn't landing content: it's excluded from the 200 words and capped at 100 words of its own.

## Extending a section in a later spec

1. Find the section's `Deferred detail` entry for your topic and the section or page it names.
2. Add depth as new pages inside the section folder (for example `docs/06-extensibility/test-packs.md`) and link them from the section page. Do not restructure existing sections.
3. Remove or update the `Deferred:` entry in the section page once covered, and keep at least one entry if detail remains.
4. Update the source register, diagram index, glossary, and traceability view for anything you add.
5. Run `pwsh -File tools/validate-docs.ps1`.

## Follow-up topics for later specs

Consolidated from each section's `Deferred detail` entries.

| Section | Deferred topic | Where it would be added |
|---|---|---|
| 01 | Non-commercial cloud guidance | 12-appendix |
| 01 | Organization-specific objectives, goal mapping, and deviations | organization-specific annex (outside the North Star) |
| 02 | Organization-specific architecture decisions and deviations from the North Star | organization-specific annex (outside the North Star) |
| 02 | Organization-specific capability priorities and principle exceptions | organization-specific annex (outside the North Star) |
| 02 | Organization-specific building block choices and owners | organization-specific annex (outside the North Star) |
| 02 | Organization-specific sizing and capacity plans | organization-specific annex (outside the North Star) |
| 02 | Government and sovereign cloud architecture variants | 12-appendix |
| 02 | Integration decisions per system and connection settings | organization-specific annex (outside the North Star) |
| 02 | Organization-specific dependency tracking and roadmap items | organization-specific annex (outside the North Star) |
| 02 | Organization-specific data flow inventories and data protection impact assessments | organization-specific annex (outside the North Star) |
| 02 | Organization-specific program calendars and RACI | organization-specific annex (outside the North Star) |
| 03 | Full industry persona catalogs | organization-specific annex (outside the North Star) |
| 03 | Channel-specific commercial terms for Copilot licenses (discount programs stay out of scope) | 03-licensing-and-cost/purchasing-and-bundles.md |
| 03 | Government and sovereign cloud purchasing | 03-licensing-and-cost |
| 03 | Per-service credits-per-task benchmarks and Copilot Chat pay-as-you-go meter-level forecasting | 03-licensing-and-cost |
| 03 | Per-business-unit spending policy change automation | 03-licensing-and-cost |
| 03 | Chargeback rate cards and internal invoicing rules | A commercial annex to 03-licensing-and-cost |
| 03 | Support cost allocation for extensions | 04-governance-operating-model |
| 03 | Organization-specific showback report layouts | organization-specific annex (outside the North Star) |
| 03 | License review tool configuration and waiting list records | organization-specific annex (outside the North Star) |
| 04 | Certification evidence templates per tier | 04-governance-operating-model |
| 04 | Organization-specific policy texts and attestation records | 04-governance-operating-model |
| 04 | Council member onboarding, forum agendas and minutes, and governance evidence pack templates | 04-governance-operating-model |
| 04 | Registry review and governance operations runbooks | 04-governance-operating-model |
| 05 | Tenant-specific label taxonomy and DLP policy catalog | 12-appendix |
| 05 | Framework-specific control mappings and evidence templates for regulated industries | 12-appendix |
| 05 | Tenant group IDs, application selections, sign-in evidence and named location ranges | organization-specific annex (outside the North Star) |
| 05 | Tenant group names, membership lists and assignment evidence | organization-specific annex (outside the North Star) |
| 05 | Tenant-specific incident runbooks and responsible AI assessment templates | 12-appendix |
| 05 | Site identifiers, approved groups and oversharing wave evidence | Organization-specific annex |
| 05 | Organization-specific test cases for agents and extensions | organization-specific annex (outside the North Star) |
| 05 | Tenant-specific Defender and Purview alert policy configuration | organization-specific annex (outside the North Star) |
| 06 | Certification evidence templates per tier | 04-governance-operating-model |
| 06 | Vendor-specific connector configurations | organization-specific annex (outside the North Star) |
| 06 | Industry-specific maker scenario catalogs | organization-specific annex (outside the North Star) |
| 06 | Governance record template and registry export automation | 04-governance-operating-model |
| 06 | Organization-specific extension type decisions per scenario | organization-specific annex (outside the North Star) |
| 07 | Country-specific champion recognition and incentive rules | organization-specific annex (outside the North Star) |
| 07 | Country-specific works council and employee representative requirements | 05-security-compliance-responsible-ai |
| 07 | Wave calendars, gate dates, and business unit sequencing, industry-specific persona and scenario catalogs, and learning paths | organization-specific annex (outside the North Star) |
| 07 | Service desk tool configuration for wrong-answer reports | organization-specific annex (outside the North Star) |
| 07 | Localized notice texts and sending tool configuration | organization-specific annex (outside the North Star) |
| 07 | Re-enablement record store configuration | organization-specific annex (outside the North Star) |
| 08 | Vendor-specific connector, MCP, and ITSM configurations | organization-specific annex (outside the North Star) |
| 08 | Tenant-specific Multi-Geo and residency configuration, group IDs, named location ranges and sign-in evidence | organization-specific annex (outside the North Star) |
| 08 | Full industry scenario and persona catalogs | organization-specific annex (outside the North Star) |
| 08 | Workflow designs for the organization's own processes and systems | organization-specific annex (outside the North Star) |
| 08 | Service level agreements and support contracts for custom integration components, and proxy and firewall configurations | organization-specific annex (outside the North Star) |
| 08 | Organization-specific pattern decisions per integration | organization-specific annex (outside the North Star) |
| 08 | Organization-specific Azure landing zone and quota configuration for custom-engine agents | organization-specific annex (outside the North Star) |
| 08 | Government and sovereign cloud availability of integration capabilities | 12-appendix |
| 09 | Government and sovereign cloud source availability | 12-appendix |
| 09 | Country-specific works council requirements for measurement | 05-security-compliance-responsible-ai |
| 09 | Target values, scorecard values, value metric catalogs, store implementation, and report layouts | organization-specific annex (outside the North Star) |
| 09 | Organization-specific KPI targets beyond the North Star defaults | organization-specific annex (outside the North Star) |
| 09 | Organization-specific review calendars and minutes templates | organization-specific annex (outside the North Star) |
| 10 | Organization-specific numeric targets per criterion, assessment questionnaires and tooling, AI council templates and meeting records, and roadmaps, target stages, and gate dates | organization-specific annex (outside the North Star) |
| 10 | Integration rollout sequences for other industries | organization-specific annex (outside the North Star) |
| 10 | Country-specific residency and works council requirements per region | 05-security-compliance-responsible-ai |
| 10 | Organization-specific revert runbooks | organization-specific annex (outside the North Star) |
| 10 | Evidence pack store configuration | organization-specific annex (outside the North Star) |
| 10 | Government and sovereign cloud availability of capabilities by stage | 12-appendix |
| 11 | Organization-specific decision record templates and announcement texts | organization-specific annex (outside the North Star) |
| 11 | Automation tool configurations, scripts, and connection settings | organization-specific annex (outside the North Star) |
| 11 | Roadmap feed and ITSM feed configuration | organization-specific annex (outside the North Star) |
| 11 | Government and sovereign cloud release information and availability | 12-appendix |
| 11 | Detection and hunting queries and SIEM configuration | organization-specific annex (outside the North Star) |
| 11 | Organization-specific evaluation record forms and record store configuration | organization-specific annex (outside the North Star) |
| 11 | Organization-specific evaluation calendars and forum dates | organization-specific annex (outside the North Star) |
| 11 | Organization-specific approved model list and model deployments | organization-specific annex (outside the North Star) |
| 11 | Pilot calendars and business change freeze dates | organization-specific annex (outside the North Star) |
| 11 | Organization-specific process dashboards and review minutes | organization-specific annex (outside the North Star) |
| 11 | Red-team prompt sets and test case content | organization-specific annex (outside the North Star) |

## Commits and pull requests

- Changes follow the agentic Spec-Driven Development process in [process.md](./process.md) (constitution, Delivery Process D1–D7): open an issue with the *Feature request (SDD)* form, and the feature lives in `specs/<NNN>-<slug>/`, where `NNN` is the issue number. Editorial fixes that change no recommendation, decision, fact, or diagram meaning, and harness changes, use the `sdd:exempt` label with a reason instead. So does a correction that only makes published content meet an already approved requirement, under the [conditions in process.md](./process.md#1-capture-the-request). [CONTRIBUTING.md](../CONTRIBUTING.md) covers outside contributions, and [setup.md](./setup.md) covers the harness configuration.
- Use Conventional Commits only: `type(scope): description`, for example `docs(extensibility): add plugin test pack guidance`. End the message with a `Refs #<issue>` footer when there is an issue.
- The pull request title follows the same style, because the squash merge uses it as the commit title, and the body starts with `Closes #<issue>`.
- Check each pull request against the five constitution principles: architecture first and implementation-grounded; visual-first with two diagram tiers; layered and consistent views with traceability; secure, governed, and compliant by design; scalable, phased, and measurable adoption. Justify any deviation in the description.
- A pull request that adds, changes, or removes a Deferred detail entry, a known limitation, or a manual procedure states in its description whether it affects the [engineering projects page](./12-appendix/engineering-projects.md), and updates the page in the same pull request if it does.

## Validate before you commit

```powershell
pwsh -File tools/validate-docs.ps1
```

The script fails on structural problems (missing headings, broken links, unknown source ids, missing diagram metadata, secrets or tenant-identifier patterns, tracked icon files) and warns on length and duplicated headings. The one-home-section rule and fact accuracy remain manual review items. CI runs the same script in the `Project checks` job on every pull request.
