# Research: Continuous Evaluation and Improvement

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md)

Sources: three research passes fetched directly from Microsoft Learn, microsoft.com, and one Microsoft Community Hub post on 2026-11-24 (change intake and admin controls; quality evaluation, red teaming, and models; automation and detection), plus a review of sections 03 to 10 and the appendix registers. Full reports are kept outside the repository. Register ids are cited where a page is already registered; new ids start at S-496 (R13). Every product fact below is verified 2026-11-24 unless a date is given.

Decision format: **Decision** (what is chosen), **Rationale**, **Alternatives considered**.

## R1 – Page structure

- **Decision**: Rewrite the overview and add nine flat pages in `docs/11-continuous-evaluation/`, one reader question each, in reading order:

  | Page | Reader question | Stories and requirements |
  |---|---|---|
  | `index.md` | What does section 11 cover, and which page answers my question? | FR-002, FR-026 |
  | `change-intake.md` | Which Microsoft and vendor sources do we watch, and how is a change triaged? | US1, US6; FR-007, FR-008 |
  | `evaluation-criteria.md` | How do we score a change, and who may read the record? | US1; FR-009, FR-010 |
  | `pilots-and-release-timing.md` | Who pilots a change, for how long, and how does it fit Microsoft's rollout? | US2; FR-011, FR-012 |
  | `adoption-decisions.md` | Who decides, which options exist, and what happens after a decision? | US1, US2, US5; FR-013 to FR-015, FR-020 |
  | `quality-evaluation.md` | How do we keep our agents and extensions working as Microsoft changes? | US3; FR-016, FR-017, FR-020 |
  | `model-evaluation.md` | How do we evaluate model and provider changes, and pick models for custom-engine agents? | US4; FR-018, FR-019 |
  | `automation-catalog.md` | Which recurring tasks are automated, from which stage, and with which Microsoft APIs? | US6; FR-022 |
  | `detection-rules.md` | Which AI incidents do we detect, from which Microsoft data, and who owns the rules? | US6; FR-027 |
  | `process-and-currency.md` | How do we measure the process and keep the North Star current? | US5, US6; FR-021, FR-023 |

- **Rationale**: The 008 and 009 pattern (overview plus subpages) keeps each page near 900 words. Section 11 now holds two loops (Microsoft changes and the quality of the organization's own agents), automation, and detection, which section 11 resolves as the last content section. Pilots and decisions are split because each carries five or more North Star defaults; automation and detection are separate because they have different owners (platform owner, security and compliance reviewer).
- **Alternatives considered**: One page per loop (over 2,000 words each); folding detection rules into section 05 (section 05 deferred them here, FR-027); folding process measures into the overview (the overview stays a routing page).

## R2 – Naming and terms

- **Decision**: The section title becomes "Continuous evaluation and improvement"; the folder stays `11-continuous-evaluation` (FR-002). Glossary changes:
  - new terms: change item, scoping control, early observation, accept and prepare, test pack, smoke set, approved model list, model template (Microsoft term, Cowork spending policies [S-063]), automation catalog, detection rule category, emergency switch-off, business change freeze;
  - updated term: "Evaluation record" (one record per feature; pass, concern, or fail per criterion; shared and restricted parts);
  - canonical roles stay the glossary roles; "Frontier subset" stays the section 07 term.
- **Rationale**: Readers meet these terms on several pages and in sections 07, 08, and 10.
- **Alternatives considered**: Keeping "Continuous feature evaluation" (rejected in clarification); calling test packs "test suites" (section 06 uses "test set" for a single item's prompts; "test pack" is the deferred-entry wording).

## R3 – Change intake and triage (US1; FR-007, FR-008)

- **Decision**: Sources, cadence, and triage (North Star defaults on `change-intake.md`):

  | Source | What it gives | Status | Check |
  |---|---|---|---|
  | Microsoft Copilot Roadmap, RSS feed or release communications MCP server [S-487], [S-498] | Early signal: In development, Rolling out, Launched; estimated dates "subject to change"; rollout start reflects Standard release | GA page; MCP server documented, unauthenticated | Weekly; change item opens at "In development" or "Rolling out" (plan decision) |
  | Message center and its Graph API [S-222], [S-496], [S-497], [S-371], [S-501] | Posts with category, tags (Major update, Retirement, New feature, Admin impact, User impact, Data privacy, Deferred feature, Feature update), Act by date, Relevance, Timing of change | GA; Graph v1.0, `ServiceMessage.Read.All` | Daily through the section 08 ITSM intake; reviewed weekly |
  | Release Notes for Microsoft 365 Copilot [S-220] | Biweekly sections with roadmap ids; gradual rollout within a tenant | GA | Weekly |
  | What's new in Copilot Cowork [S-221] | Monthly sections; model changes (for example a model retired and replaced) | GA | Weekly |
  | What's new in Microsoft Purview [S-491]; Microsoft Entra releases and announcements [S-505]; What's new in Microsoft Agent 365 (Community Hub) [S-506] | Control changes in Purview, Entra, Agent 365 | Purview monthly; Entra page newest section June 2026 (stale); Agent 365 has no Learn what's-new page | Weekly |
  | Service health [S-507] | Incidents and advisories; hourly incident updates | GA | Daily (operations) |
  | Microsoft Products and Services Data Protection Addendum [S-503], subprocessor list [S-504] | AI subprocessor notice: 30 days, with the ability to disable use until at least 6 months after notice | Contract (last updated 2026-11-01) | On notice |
  | Service descriptions and licensing terms: Microsoft Copilot service description [S-070], Microsoft Agent 365 service description [S-081], License options for Microsoft Copilot [S-061], Product Terms | Feature tables, license requirements, terms of use | GA | Monthly by the cost owner (analysis decision 2026-11-25) |
  | Vendor notices under the section 06 vendor review clause (FR-007) | Material changes by third-party vendors, 30 days ahead where the vendor commits | North Star design | On notice; registry and vendor release notes weekly |

  - Message center now often posts "launch-day announcements instead of early notifications" [S-497], while it promises at least 30 days' notice only when an admin must act [S-222]; Microsoft can't give the exact date a change reaches a tenant [S-496]. The 95% "decided before reaching users" target therefore counts only changes announced ahead of rollout; launch-day changes are a separate target (plan decision, FR-023).
  - Planner sync puts posts into one plan and one bucket [S-373]; the Microsoft 365 message center connector (preview) only schedules that sync and doesn't list posts [S-525]. Reading posts in a flow goes through Graph (S-371), linked from section 08.
  - Roles: some admin roles (for example Compliance administrator, Conditional access administrator) have no Message center access [S-222], so the platform owner triages and shares Data privacy posts only with the roles allowed to read them.
  - Triage: change types, relevance, risk tier (section 04 criteria), section 10 major change and policy change tests, scoping control (yes or no, which), outcome (no action, record only, evaluate), within 5 business days of the post; one evaluation record per feature; a later post re-opens triage only when scope, data handling, controls, licensing, or status change.
- **Rationale**: The Roadmap and release notes are the only documented early signals once Message center moved to launch-day posts; the Graph API and Planner sync are GA and already in section 08.
- **Alternatives considered**: Message center only (misses early signals); daily manual review of all pages (cost without benefit; Message center arrives daily through ITSM already).

## R4 – Evaluation criteria and record (US1; FR-009, FR-010)

- **Decision**: Ten criteria scored pass, concern, or fail, no overall score; blocking criteria: risk and data, control coverage, legal and works council, availability. Evidence per criterion:

  | Criterion | Assessor | Evidence (Microsoft source) |
  |---|---|---|
  | Value | business owner | A prioritized scenario with a section 09 measure |
  | Risk and data | security and compliance reviewer | What data the feature reads, writes, or sends; providers and subprocessors [S-504], [S-231]; section 10 major change test |
  | Control coverage | security and compliance reviewer | Audit record type and fields (for example `CopilotInteraction`, agent fields, `JailbreakDetected`) [S-103]; DLP and label support [S-101]; Agent 365 registry and tools visibility and block [S-082], [S-255]; Entra Conditional Access target |
  | Cost | cost owner | Section 03 forecast; new Copilot Credit service or meter; spending policy auto-apply (on by default [S-063]; section 03 keeps it off) |
  | Support and training | program lead | Section 07 support model and training readiness |
  | Availability | platform owner | Status (GA, preview, Frontier), cloud, region, languages; Deferred release and Frontier not in government clouds [S-224], [S-223] |
  | Reversibility | platform owner | The admin control that turns the change off or scopes it [S-486], [S-087], [S-255], [S-063] |
  | Stage fit | program lead | Section 10 capability unlock table |
  | Accessibility | platform owner | Microsoft Accessibility Conformance Reports where published [S-520]; an assistive technology user in the pilot |
  | Legal and works council | security and compliance reviewer; business owner with HR | Section 07 rule; triggers: employee monitoring, employee data use, jobs |

  - Scoring rules, cost thresholds (10% forecast rise; budget overrun with value-case exception), availability rules (cloud or residency fail; language or region gap concern; preview routes to Frontier), non-blocking fail (defer by default, conditions within 90 days), accessibility, legal and works council, record access (shared and restricted parts), and retention (3 years; run logs 12 months) are the clarified defaults (spec Clarifications).
  - Microsoft publishes Accessibility Conformance Reports for "M365 Copilot" and "Microsoft Copilot" entries; an ACR for Copilot Cowork is not documented by Microsoft (verified 2026-11-24) [S-520].
- **Rationale**: The criteria reuse the existing section homes (03 cost, 04 risk tiers, 05 controls, 07 support and works council, 10 stage fit); the evidence column turns each criterion into a check a reviewer can repeat.
- **Alternatives considered**: Weighted numeric scores (rejected in clarification); one assessor for all criteria (loses section expertise).

## R5 – Pilots and release timing (US2; FR-011, FR-012)

- **Decision**: Pilot defaults on `pilots-and-release-timing.md` (2 weeks for generally available changes with an Entra-scoped pilot group; 4 weeks Frontier subset only for Frontier or preview; one extension; at most 3 concurrent pilots per audience, no two on the same app or measure; pass rule; early observation without a scoping control; business change freezes). Scoping controls by change type:

  | Change | Scoping control | Source |
  |---|---|---|
  | Frontier features and Frontier agents | Frontier: all users or specific users and groups; up to 3 hours to apply; newly published Frontier agents only for enrolled users; doesn't override agent settings; never enables AI providers | [S-223] |
  | Agents in Copilot Chat | Agent settings User access: all, no users, or specific users or groups; Agent and plugin access by publisher type | [S-087] |
  | Plugins, skills, MCP servers, connectors | Deploy to all users or specific groups; block per tool in Agents > Tools; clearing a connector type also blocks future connectors of that type; federated connectors have a 7-day admin review before users get them | [S-126], [S-084], [S-255], [S-164] |
  | Cowork access and Cowork models | Spending policy groups; customized model templates per policy (Cowork only, at least two models); one policy applies per service under the section 03 selection rule (linked, not restated; analysis decision 2026-11-25, ninth pass) | [S-063], [S-045] |
  | Model providers (subprocessors) | AI providers setting, scoped to users or Entra groups | [S-231] |
  | Copilot settings (for example Azure DevOps data, package uploads) | Some settings scope to users or groups; others are tenant-wide | [S-486] |
  | Services under release preferences | Deferred release: about 30 days after Standard rollout begins, only for features tagged Major update and Deferred feature; up to 10,000 exceptions; covers New Outlook, Outlook on the web, OneDrive, SharePoint, Office for the web, Teams, and the admin center | [S-224], [S-499] |
  | Copilot GA features without a toggle | None: gradual rollout to a subset of users within a tenant; Microsoft may pause a rollout for quality issues | [S-220], [S-499] |

  - Targeted release: no enrollment changes from November 2026; retired in January 2027 [S-500], [S-224].
  - Whether release preferences cover Copilot Chat, agents, or Cowork is not stated; only implied by the services list (verified 2026-11-24) [S-224].
- **Rationale**: A pilot needs a control that limits who gets the change; the table makes the "pilot or early observation" triage decision repeatable.
- **Alternatives considered**: A dedicated test tenant for every pilot (section 08 allows it only when a change can't be scoped; it can't show real usage).

## R6 – Adoption decisions and follow-through (US1, US2, US5; FR-013 to FR-015, FR-020)

- **Decision**: On `adoption-decisions.md`: decision options (adopt, adopt with conditions, extend the pilot, defer with a revisit date, decline with the control that keeps it off, retire or replace, accept and prepare); decision makers by risk tier through existing section 04 rows (Low platform owner; Medium design authority and publishing board; High or major change AI council); decision times (before users, within section 04 times; short notice: pre-emptive options and an extra review); conditions; defer and revisit; business-unit scope only for a meaningful regulatory reason; emergency switch-off with confirmation within 5 business days; communication of every decision through section 07; follow-through table with the Microsoft control per action; handoff to section 10 (capability unlock proposal, major change to the targeted re-check, roadmap items).
  - Microsoft-initiated changes: features turned on by default (examples: Dynamics 365 integrations in Cowork enabled by default [S-126]; spending policy auto-apply [S-063]; Anthropic models on by default outside EU, EFTA, and UK [S-231]); retirements under the Modern Lifecycle Policy (at least 30 days' notice when customers must act; 12 months when no successor exists, excluding free services and previews [S-502]); a Copilot-specific retirement notice period is not documented by Microsoft (verified 2026-11-24).
  - Off until evaluated: new providers off at the provider setting; new Cowork models only in a pilot policy's model template; new Microsoft-built agents and tools limited through Agent and plugin access and Tools block [S-087], [S-255]; the defaults of these settings for newly published Microsoft agents and tools are not documented by Microsoft (verified 2026-11-24).
  - Section 05 keeps Anthropic models on as its North Star default; section 11 doesn't re-decide it, and new Claude versions follow the model template rule.
- **Rationale**: Reuses section 04 forums and times, section 07 templates, section 10 handoffs; adds only what section 11 owns.
- **Alternatives considered**: A new section 04 decision right for feature adoption (existing rows cover platform configuration).

## R7 – Continuous quality evaluation (US3; FR-016, FR-017, FR-020)

- **Decision**: On `quality-evaluation.md`:
  - **Tools by item type** (the test tool is the organization's choice; preview developer tooling allowed, plan decision):

    | Item | Microsoft tool | Status |
    |---|---|---|
    | Declarative agents | Microsoft 365 Copilot Evaluations CLI v2 (default, preview) and v1 (fallback) [S-508], [S-509]; default evaluators Relevance and Coherence, 1–5, threshold 3; consumes Copilot Credits; Work IQ Dev Tools `wiqd agent eval` and CI/CD quality gate [S-134], not a whole-plugin evaluator (analysis decision 2026-11-25, tenth pass) | v1 unlabeled; v2 preview |
    | API and MCP plugins | Only the Evaluations CLI v2 preview tool-call evaluators are documented [S-509], used by default; scripted test sets with test identities for the other categories (analysis decision 2026-11-25, tenth pass) | Preview |
    | Custom-engine agents (Foundry agents, or external agents registered in Foundry) | Built-in evaluators (quality: groundedness, relevance, coherence, fluency; safety: hate and unfairness, sexual, violence, self-harm, protected material, indirect attack; agent: tool call accuracy, and intent resolution, task adherence, task completion in preview) [S-510]; continuous evaluation for Foundry agents only, scheduled dataset evaluation for Foundry agents, and scheduled trace evaluation also for external agents, matched by their OpenTelemetry agent id, which needs their traces in the Application Insights resource connected to the Foundry project [S-511] (analysis decision 2026-11-25, fourteenth pass); GitHub Actions and Azure DevOps evaluation (preview) [S-512] | Mixed |
    | Red teaming | AI Red Teaming Agent (PyRIT-based; attack success rate; scorecard; cloud runs in four regions; run in a non-production "purple" environment) [S-513]; planning guidance (diverse red teamers, manual round before systematic measurement, regular reports) [S-514] | Local preview; concept and cloud unlabeled with preview APIs |
    | Cowork skills, Copilot connectors | No Microsoft evaluator documented (verified 2026-11-24); scripted test sets with test identities | – |

  - **What evaluation doesn't replace**: responsible AI validation at publishing [S-253], content moderation, and security testing for prompt injection [S-508].
  - **Built-in protections (first layer)**: Microsoft runs jailbreak classifiers and exposes `JailbreakDetected` in audit [S-117], [S-103]; Defender for Office 365 Plan 2 detects prompt injection in inbound email [S-237]; Cowork's action approval is its primary safety mechanism, and custom skills aren't validated by Microsoft [S-119]; for custom-engine agents, Prompt Shields user prompt detection is on by default and document attack detection must be enabled [S-515].
  - **Production signals**: Agent 365 Activity tab (active users, sessions, exceptions, run-time, 30 days; third-party agents need E7 or Agent 365) [S-382]; Agents usage report (preview) [S-256]; admin feedback in the admin center [S-162].
  - **Test categories**: build on the section 06 pre-release tests (functional, permission and data boundary, adversarial, host compatibility, cost) and add grounding, abstention, accessibility, and load; the security categories are adversarial, authorization, data leakage, and label and DLP enforcement.
  - **Metrics and thresholds**: security categories pass 100%; quality evaluators at or above the item's baseline (the last accepted run), with Microsoft's default threshold 3 of 5 as the floor for Relevance and Coherence; task success uses the section 09 QUA-O sampling.
  - Cadence, impact-based selection, depth by tier, shared components, ownership, Copilot center of excellence standardization, red-team handling, test run costs, and the Agentic enterprise testable definitions are the clarified defaults.
- **Rationale**: Each item type gets a documented Microsoft tool where one exists, and a scripted fallback where none exists; the first layer of Microsoft protections is stated so the red-team sets target what the organization adds.
- **Alternatives considered**: Copilot Studio evaluation (out of scope); a single tool for all item types (no Microsoft tool covers skills and connectors).

## R8 – Model and provider evaluation (US4; FR-018, FR-019)

- **Decision**: On `model-evaluation.md`:
  - **Copilot and Cowork**: "not every model change is communicated" through a dedicated announcement; Message center is used when a change needs admin action, affects contractual, compliance, security, privacy, or data processing commitments, or is a significant service change [S-504]; admins can't choose or pin models in Microsoft 365 Copilot or Copilot Chat (not documented by Microsoft, verified 2026-11-24); provider-level on or off [S-231]; Claude on by default outside EU, EFTA, and UK, with changes to the EU, EFTA, and UK setting on 2026-12-09 [S-231], [S-238]; independent processors are off until an admin enables them [S-504]; Cowork models: admins disable models tenant-wide, model templates scope per spending policy, "Auto" picks from the remaining models, and in the EU Data Boundary only GPT models are supported [S-317], [S-063].
  - **Notice**: AI subprocessors get 30 days' notice with the ability to disable until 6 months after notice [S-503].
  - **Custom-engine agents**: Foundry catalog and model leaderboards (preview) [S-518]; deployment types and residency (Global: any Azure region; Data Zone: US, EU, or APAC; Standard and Regional: customer geography) [S-517]; lifecycle (GA models generally 18 months; 12 months for Anthropic, DeepSeek, Fireworks, and Mistral generally available models; a minimum of six months from Grok 4.7 onward (analysis decision 2026-11-25, tenth pass); GA retirement notice at least 60 days; preview at least 30 days; automatic upgrades for Global, Data Zone, and Standard deployments, not Provisioned; emergency retirement possible) [S-516]; version upgrade policies, with at least two weeks' notice before a new default version [S-519].
  - **Approved model list** (enterprise architect, quarterly), selection criteria (quality, safety, cost, latency, data residency, provider terms, lifecycle), replacement evaluated 30 days before retirement (fits the 60-day GA notice).
- **Rationale**: The section 10 major change test treats a new provider as major; the DPA notice and provider toggles give the evaluation time and control.
- **Alternatives considered**: Pinning models (not possible in Copilot); turning every new Cowork model off tenant-wide (replaced by model templates, plan decision).

## R9 – Automation catalog (US6; FR-022)

- **Decision**: On `automation-catalog.md`, one row per task; manual procedure from the stage its home page introduces the task; automation from Production (store feeds) or Scale (license and adoption tasks):

  | Task (home) | Microsoft API or connector | Status and permission | From |
  |---|---|---|---|
  | Message center intake (08) | Pointer row only: see section 08 (analysis decision 2026-11-25, sixth pass) | See section 08 | See section 08 |
  | Monthly inactivity check (03) | Copilot usage user detail report [S-406]; licensing group membership changes with group-based licensing [S-068] and the section 08 administrative-unit-scoped role (analysis decision 2026-11-25, eighth pass); lifecycle workflows remove licenses on leave [S-521] | Banner says beta while v1.0 URLs are listed; `Reports.Read.All`; licensed users only; concealed names are hashed unless the report setting shows them; lifecycle workflows need Entra ID Governance or Entra Suite | Scale |
  | License review notices (07) | Graph `sendMail` scoped with RBAC for Applications [S-524], [S-523]; organizational messages (section 07) [S-291] | v1.0, `Mail.Send`; app-only Teams chat messages are not supported | Scale |
  | Monthly re-enablement record (07) | Organizational message details [S-291]; champion session and contact logs (owner-supplied, group level) (analysis decision 2026-11-25, eighth pass) | An API or export for organizational message results to be checked; otherwise a manual procedure that automation only compiles | Scale |
  | Source snapshots and restricted load step (09) | Copilot usage summary and trend reports [S-407], [S-408], as in section 09 (analysis decision 2026-11-25, eighth pass); audit log query [S-457]; Cost Management exports [S-440]; Agent 365 Package Management API [S-445] | Audit query v1.0, but `CopilotInteraction` only in the beta record-type enum; package API preview, needs Agent 365 | Production |
  | KPI extract (09) and evidence pack assembly (10) | From the consolidated measurement data store | Organization's choice | KPI extract Production; evidence packs Scale |
  | Showback (03) | Copilot Cost Management API [S-380], [S-435]; admin center cost management export [S-065]; Copilot Credits report (preview, 30 days) [S-439]; Azure Cost Management for pay-as-you-go [S-066] | Cost Management API beta (used now; production use not supported); admin center Consumption tab export generally available, point-in-time, as the manual fallback [S-065]; no generally available programmatic API or scheduled export for Copilot Credits by user, group, policy, or service (verified 2026-11-24; analysis decision 2026-11-25, eleventh pass) | Moves to GA APIs when released |

  - Data protection per row: least-privilege managed identities, section 09 measurement privacy and restricted load step, no per-user data in reports beyond the section 03 license review.
- **Rationale**: Lists the documented Microsoft interfaces with their real status, so automation is built only where an API exists and the manual fallback stays.
- **Alternatives considered**: Automating everything from Production (license tasks have low volume before Scale); waiting for GA APIs before any automation (most usage and cost APIs are beta).

## R10 – Detection rule categories (US6; FR-027)

- **Decision**: On `detection-rules.md`, owned by the security and compliance reviewer, run by operations and support, reviewed quarterly, after each AI incident, and after each major Microsoft change; each category maps to a section 05 severity and playbook; no query content:

  | Category | Microsoft data source | Status and license |
  |---|---|---|
  | Prompt injection and jailbreak | Purview audit `JailbreakDetected` [S-103]; Defender XDR detection of threats to AI agents [S-526]; Defender for Office 365 prompt injection detection in email [S-237]; Prompt Shields for custom-engine agents [S-515] | Audit Standard; Defender agent detection preview, needs Agent 365 onboarding; Defender for Office 365 Plan 2 |
  | Oversharing and sensitive data exposure | Audit `AccessedResources` with labels [S-103]; DSPM for AI (classic) activity explorer [S-531]; Insider Risk Management Risky AI usage [S-225], [S-452] | Risky AI usage template unlabeled while its indicators are preview; Insider Risk Management needs a supported subscription such as Microsoft 365 E5; DSPM for AI needs auditing on, Copilot licenses, and pay-as-you-go for other AI apps (analysis decision 2026-11-25, tenth pass) |
  | Risky agent activity | Agent 365 risk signals [S-082]; ID Protection for agents [S-527]; Defender real-time protection for agents and Agent 365 tooling servers [S-227] | Risk signals need E7 or Agent 365; ID Protection for agents will need Agent 365; real-time protection GA for Agent 365 tooling servers, preview for Foundry agents |
  | Data exfiltration through connectors or MCP servers | Defender real-time protection (secret exfiltration, unsafe email domain) [S-227]; Agents > Tools block [S-255] | As above |
  | Inappropriate content | Communication compliance for Copilot [S-226] | No pay-as-you-go charge for Microsoft 365 Copilot data |
  | Unusual Copilot Credit consumption | Spending policy threshold emails [S-063]; Azure anomaly alerts for pay-as-you-go meters [S-529] | Admin center GA; Azure anomaly alerts subscription scope, not for prepaid credits |
  | Threats to the Azure OpenAI and Azure AI Model Inference resources of custom-engine agents | Defender for Cloud AI threat protection (Azure OpenAI and Azure AI Model Inference) [S-530] | GA; billed separately |

  - SIEM: the Microsoft Sentinel "Microsoft Copilot" connector ingests Copilot activity into the `CopilotActivity` table (lake only), and an Agent 365 connector exists [S-528]; Sentinel analytics rule templates for Copilot are not documented by Microsoft (verified 2026-11-24).
- **Rationale**: Each category names a Microsoft signal the organization can turn on, with status and license; the queries stay organization-specific.
- **Alternatives considered**: Query catalogs (excluded by FR-025); leaving detection with section 05 (section 05 deferred it here).

## R11 – Process measures and North Star currency (US5, US6; FR-021, FR-023)

- **Decision**: On `process-and-currency.md`: process targets (90% triaged within 5 business days; 95% of changes announced ahead decided before they reach users; launch-day changes decided within section 04 times as a separate target, less any pilot period; no open item older than 60 days without a revisit date), prioritization order, reporting at the section 09 monthly program review, and revalidation (event-driven within 10 business days; quarterly full checklist before the steering review; yearly page review; program lead accountable, workstream owners update, enterprise architect checks consistency).
  - Section 09 targeted change: a GOV-O measure "changes announced ahead decided before they reach users" (threshold 95%, from Production) and a QUA-L measure "re-tests passed after Microsoft changes" (security categories 100%, quality at or above baseline, from Production), added to `kpi-catalog.md` and `targets-and-thresholds.md`. Thresholds (analysis decision 2026-11-25): GOV-O baseline at the Controlled pilot, at least 95% from Production, band 10%; QUA-L two rows from Production: security categories 100% (band 0), quality at or above baseline at least 90% at Production and Scale and 95% at Agentic enterprise (band 10%).
- **Rationale**: Only measures that guard users and quality become KPIs; the rest stay process targets in section 11.
- **Alternatives considered**: A new KPI id for evaluation (rejected in clarification).

## R12 – Icons and diagrams

- **Decision**: Every page has a generic Mermaid diagram and a reference-style `.drawio.svg` with a `**Steps**:` list, D-11-01 to D-11-20 in reading order. The old D-11-01 and D-11-02 are replaced, and `feature-intake.drawio.svg` is deleted. Icons come from the local sets already used in sections 03 to 10 (Azure, Microsoft Entra, Microsoft 365, Power Platform); Microsoft 365 admin center surfaces (Message center, release preferences, Copilot settings, spending policies), Microsoft Purview, the Microsoft Copilot Roadmap, and Copilot Cowork use labeled neutral shapes, as in sections 09 and 10. Copilot Studio icons are never used.
- **Rationale**: Matches the reference-architecture style and the icon gaps already documented.
- **Alternatives considered**: Keeping the older lane-style D-11-02 (not reference style).

## R13 – Cross-section edits and registers

- **Decision** (FR-001, FR-024; minimal edits plus the targeted changes the spec names):
  - deferred entries resolved or re-pointed (all 25):

    | From | Entry | Resolved on |
    |---|---|---|
    | 03 index; 03 license lifecycle | Showback on GA APIs; automation of the inactivity check and licensing group changes | `automation-catalog.md` |
    | 05 agent and extension security; 06 build standard, index, release pipeline, testing and operations, extension threat model | Plugin and agent test packs and evaluation metrics (including red-team prompt sets) | `quality-evaluation.md` |
    | 05 threat protection | Detection rules and hunting queries | `detection-rules.md` |
    | 06 extension types; 08 hosting architecture; 11 | Model selection for custom-engine agents | `model-evaluation.md` |
    | 07 communication templates; 07 measuring adoption | Notice sending; re-enablement record | `automation-catalog.md` |
    | 07 support and feedback | Test sets from recurring wrong answers | `quality-evaluation.md` |
    | 08 index; 08 integration patterns; 08 ITSM integration | New integration capabilities; preview patterns and new APIs; Message center criteria and targets | `change-intake.md`, `evaluation-criteria.md`, `process-and-currency.md` |
    | 09 KPI catalog; 09 measurement data foundation; 09 reviews and actions | New reports and metric changes; snapshots and load step; KPI extract | `change-intake.md`, `automation-catalog.md` |
    | 10 capabilities and controls; 10 sustain and revert; 10 evidence packs | Stage placement of new capabilities; re-check triggers; evidence pack assembly | `adoption-decisions.md`, `automation-catalog.md` |
    | 11 | Evaluation record template and scoring scale | `evaluation-criteria.md` |

    New deferred entries point to an organization-specific annex (tool configurations, detection queries, red-team prompt sets, vendor contracts) or to `12-appendix` (government cloud availability).
  - links from pages that rely on section 11 to the page that now covers their topic (sections 06, 07, 08, 09, 10);
  - section 10: remove "placeholder" from `roadmap-planning.md` and diagram D-10-12; add the two testable definitions ("continuous evaluation", "model-change regression") to the `stage-criteria.md` testable definitions table under the criteria change control, with a decision record;
  - section 09: the GOV-O and QUA-L measures and threshold rows (R11);
  - section 06: the vendor notice clause in the "Change notification" row of the vendor review questionnaire on `extension-threat-model.md` (material changes announced at least 30 days ahead; where a vendor won't commit, the gap is a section 04 exception; analysis decision 2026-11-25, fourteenth pass);
  - section 06: the recertification triggers for model, connector or MCP server, and host narrowed to the owner's own changes, with a link to section 11 for Microsoft-side and vendor-side changes, and the detection cell of threat scenario 8 pointed to the section 11 trigger run (analysis decision 2026-11-25, fourteenth pass); a new, removed, or changed tool still recertifies whoever makes it, the testing and operations summary and the build standard are qualified the same way, and the post-release Quality row points to section 11 test runs (analysis decision 2026-11-25, fifteenth pass);
  - title "Continuous evaluation and improvement" in the README, the contributing guide, and the link text that names section 11 (about 20 links);
  - contributing guide: topic lookup rows for the nine pages; follow-up rows for 03, 05, 06, 07, 08, 09, 10, 11 updated;
  - appendix: glossary (R2); source register S-496 to S-531 (below) and refreshed notes for changed pages; diagram index D-11-01 to D-11-20; decision records from DR-118; traceability (section 11 in the Control plane and Observability rows, plus the evaluation and detection products); revalidation checklist "Continuous evaluation items" (Gaps and Inconsistencies below).
- **New sources** (cited by at least one section 11 page; page dates from the research):

  | Id | Title | URL |
  |---|---|---|
  | S-496 | Message center FAQ | https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center-faq |
  | S-497 | What's new in Message center | https://learn.microsoft.com/en-us/microsoft-365/admin/manage/message-center-updates |
  | S-498 | Release Communications MCP Server | https://learn.microsoft.com/en-us/microsoft-365/admin/manage/mrc-mcp |
  | S-499 | Modern release options FAQ | https://learn.microsoft.com/en-us/microsoft-365/admin/manage/release-options-faq |
  | S-500 | Plan for retirement of Targeted release | https://learn.microsoft.com/en-us/microsoft-365/admin/manage/targeted-release-retirement |
  | S-501 | serviceUpdateMessage resource type | https://learn.microsoft.com/en-us/graph/api/resources/serviceupdatemessage?view=graph-rest-1.0 |
  | S-502 | Modern Lifecycle Policy | https://learn.microsoft.com/en-us/lifecycle/policies/modern |
  | S-503 | Microsoft Products and Services Data Protection Addendum | https://www.microsoft.com/licensing/docs/view/Microsoft-Products-and-Services-Data-Protection-Addendum-DPA |
  | S-504 | Understanding AI functionality and models in Microsoft Online Services | https://learn.microsoft.com/en-us/copilot/plan/ai-models-overview |
  | S-505 | Microsoft Entra releases and announcements | https://learn.microsoft.com/en-us/entra/fundamentals/whats-new |
  | S-506 | What's new in Microsoft Agent 365 (Microsoft Community Hub) | https://techcommunity.microsoft.com/blog/agent-365-blog/whats-new-in-microsoft-agent-365-ignite-2026/4571753 |
  | S-507 | How to check Microsoft 365 service health | https://learn.microsoft.com/en-us/microsoft-365/enterprise/view-service-health |
  | S-508 | Agent evaluation overview | https://learn.microsoft.com/en-us/plugins/evaluation-overview |
  | S-509 | Microsoft 365 Copilot Evaluations CLI overview | https://learn.microsoft.com/en-us/plugins/evaluations-cli-overview |
  | S-510 | Built-in evaluators reference (Microsoft Foundry) | https://learn.microsoft.com/en-us/azure/foundry/concepts/built-in-evaluators |
  | S-511 | Continuous and scheduled evaluation (Microsoft Foundry) | https://learn.microsoft.com/en-us/azure/foundry/observability/how-to/continuous-scheduled-evaluation |
  | S-512 | Evaluation in GitHub Actions (Microsoft Foundry, preview) | https://learn.microsoft.com/en-us/azure/foundry/how-to/evaluation-github-action |
  | S-513 | AI Red Teaming Agent | https://learn.microsoft.com/en-us/azure/foundry/concepts/ai-red-teaming-agent |
  | S-514 | Planning red teaming for large language models and their applications | https://learn.microsoft.com/en-us/azure/foundry/openai/concepts/red-teaming |
  | S-515 | Prompt Shields | https://learn.microsoft.com/en-us/azure/ai-services/content-safety/concepts/jailbreak-detection |
  | S-516 | Foundry Models lifecycle and support policy | https://learn.microsoft.com/en-us/azure/foundry/openai/concepts/model-retirements |
  | S-517 | Deployment types for Microsoft Foundry Models | https://learn.microsoft.com/en-us/azure/foundry/foundry-models/concepts/deployment-types |
  | S-518 | Model leaderboards in Microsoft Foundry (preview) | https://learn.microsoft.com/en-us/azure/foundry/concepts/model-benchmarks |
  | S-519 | Model versions in Microsoft Foundry Models | https://learn.microsoft.com/en-us/azure/foundry/foundry-models/concepts/model-versions |
  | S-520 | Microsoft Accessibility Conformance Reports | https://www.microsoft.com/en-us/accessibility/conformance-reports |
  | S-521 | Lifecycle workflow built-in tasks | https://learn.microsoft.com/en-us/entra/id-governance/lifecycle-workflow-tasks |
  | S-522 | group: assignLicense | https://learn.microsoft.com/en-us/graph/api/group-assignlicense?view=graph-rest-1.0 |
  | S-523 | RBAC for Applications in Exchange Online | https://learn.microsoft.com/en-us/exchange/permissions-exo/application-rbac |
  | S-524 | user: sendMail | https://learn.microsoft.com/en-us/graph/api/user-sendmail?view=graph-rest-1.0 |
  | S-525 | Microsoft 365 message center connector (preview) | https://learn.microsoft.com/en-us/connectors/m365messagecenter/ |
  | S-526 | Detect and investigate threats to AI agents (preview) | https://learn.microsoft.com/en-us/defender-xdr/security-for-ai/ai-agent-detection-protection |
  | S-527 | ID Protection for agents | https://learn.microsoft.com/en-us/entra/id-protection/concept-risky-agents |
  | S-528 | Find your Microsoft Sentinel data connector | https://learn.microsoft.com/en-us/azure/sentinel/data-connectors-reference |
  | S-529 | Identify anomalies and unexpected changes in cost | https://learn.microsoft.com/en-us/azure/cost-management-billing/understand/analyze-unexpected-charges |
  | S-530 | AI threat protection in Microsoft Defender for Cloud | https://learn.microsoft.com/en-us/azure/defender-for-cloud/ai-threat-protection |
  | S-531 | Data Security Posture Management for AI (classic) | https://learn.microsoft.com/en-us/purview/dspm-for-ai |

- **Register refreshes** (minimal factual corrections): S-006 and S-024 (newer dates); S-118, S-134, S-231, S-268 (URLs now redirect: `/copilot/plan/security-microsoft-copilot`, `/plugins/plugin-ci-cd`, `/copilot/implement/connect-to-ai-subprocessor`, `/plugins/improve-plugin`); S-231 and S-238 (dated 2026-11-20; 9 December 2026 setting change; S-238 retitled "Enable Claude models only for Copilot experiences in Microsoft 365 apps"); S-227 (updated 2026-11-24: GA for Agent 365 tooling servers, preview for Foundry agents; no license statement); S-119 (lists older Claude versions than the Cowork models page); S-380 (delegated or application not yet confirmed); S-457 (`AuditLogsQuery.Read.All` kept for Copilot audit queries, as in section 09; the page lists service-scoped permissions, least privileged `AuditLogsQuery-Entra.Read.All`, and none scoped to Copilot; `CopilotInteraction` only in the beta enum; analysis decision 2026-11-25, fourteenth pass); S-116 (agent risk no longer labeled preview); S-103 (add `JailbreakDetected` and agent fields).
- **Rationale**: Each edit lands where its single home already is.
- **Alternatives considered**: Leaving deferred entries pointing to section 11 without pages (orphaned, FR-024).

## Gaps (not documented by Microsoft, verified 2026-11-24)

- A mapping from roadmap ids to Message center posts (the Graph `details` field has no roadmap id key).
- A Copilot-, Cowork-, or agent-specific service health page.
- A Copilot-specific retirement notice period.
- Whether newly added Cowork models are on by default, and whether new models join customized model templates automatically.
- The defaults of Agent and plugin access for newly published Microsoft-built agents and tools.
- Whether release preferences cover Copilot Chat, agents, or Cowork (implied only by the services list).
- An Agent 365 "What's new" page on Microsoft Learn (published on the Microsoft Community Hub instead).
- A documented public REST API for the Microsoft Copilot Roadmap (RSS and the release communications MCP server exist).
- Admin control to choose or pin a model or version in Microsoft 365 Copilot or Copilot Chat.
- Evaluation tooling for Cowork skills, Copilot connectors, and standalone API or MCP plugins beyond the preview tool-call evaluators.
- A recommended red-teaming cadence.
- An Accessibility Conformance Report for Copilot Cowork, and accessibility testing guidance for customer-built agents.
- A generally available programmatic API or scheduled export for Copilot Credits by user, group, policy, or service (the admin center Consumption tab offers a point-in-time export [S-065]); webhook delivery of spending policy alerts.
- A Copilot-inactivity trigger for lifecycle workflows.
- Sentinel analytics rule templates for Copilot; prompt injection detection in DSPM for AI; a Graph API for Agent 365 risk signals.
- Licensing for Defender real-time protection for AI agents.

## Inconsistencies to state on the pages

- Message center promises at least 30 days' notice when admins must act [S-222], while its update page says posts now come as launch-day announcements [S-497].
- Claude defaults in EU, EFTA, and UK: "disabled by default" [S-231] versus the apps-only option "enabled by default" for tenants created after 25 March 2026 and the 9 December 2026 change [S-238]; the Cowork models page still says only GPT models in the EU Data Boundary [S-317].
- Scope of model settings: the Anthropic setting "can be scoped to sets of users or groups" [S-006] versus model settings that "are tenant-wide" [S-045]; model templates per spending policy scope Cowork models [S-063].
- The Cowork application card lists older Claude versions than the Cowork models page [S-119], [S-317].
- The Copilot usage user detail API carries a beta banner while listing v1.0 URLs [S-406]; the Package Management API likewise [S-445].
- The audit log query API is v1.0, but `CopilotInteraction` appears only in the beta record-type enum [S-457].
- The Insider Risk Management "Risky AI usage" template has no preview label while its indicators are preview [S-225], [S-452].
- The Microsoft Entra what's-new page says it is updated monthly, but its newest section is June 2026 [S-505].
- Status vocabulary differs: Message center (Scheduled, Rolling out, Launched) versus the Roadmap (In development, Rolling out, Launched) [S-222], [S-487].
- Frontier enrollment needs no Copilot license [S-223], while the Agent 365 Frontier page says a Copilot or E7 license is needed to see Copilot Frontier.
