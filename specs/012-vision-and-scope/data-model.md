# Data Model: Vision and Scope

**Plan**: [plan.md](./plan.md) | **Research**: [research.md](./research.md)

The entities below are the content units of `docs/01-vision-and-scope/index.md`. Names follow the glossary. The rows are the planned content; wording MAY be refined during implementation within the validation rules.

## Vision statement

| Field | Value |
|---|---|
| Sentence | "From assisted work to delegated work: one trusted Copilot and Cowork platform that every employee uses, every leader can measure, and the organization keeps current." (FR-008) |
| Elaboration | One sentence directly after the vision sentence, consistent with the section 02 summary: Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork as one enterprise platform to adopt, govern, and evolve, not a license rollout |
| Copies | README `## Vision` (word for word), poster D-01-02 vision band (word for word) |

**Validation**: The Summary's first sentence equals the Sentence field. The README and poster copies match it exactly.

## Strategic objectives

Fields: id, name, desired outcome (plain language, about 10 words or fewer), realized by (two or three Microsoft products or capabilities), KPI dimensions (section 09), delivering sections, accountable owner (one glossary role), contributing roles (up to two).

| Id | Name | Desired outcome | Realized by | KPI dimensions | Delivering sections | Accountable | Contributing |
|---|---|---|---|---|---|---|---|
| O1 | Better everyday work for every employee | People use Copilot daily for higher-value work | Microsoft 365 Copilot, Copilot Chat | Adoption, Business value | 07, 08, 09 | program lead | adoption champion, business owner |
| O2 | More work delegated safely to Cowork and agents | Multi-step work delegated within approval and autonomy limits | Copilot Cowork, agents, Microsoft Agent 365 | Quality, Reliability | 06, 08, 10 | platform owner | maker/developer, security and compliance reviewer |
| O3 | Trusted and compliant AI on the organization's data | AI uses only what people may access, under audited controls | Microsoft Entra, Microsoft Purview | Security and compliance, Governance | 04, 05 | security and compliance reviewer | platform owner, AI council |
| O4 | Value proven and cost controlled | Each scenario proves value against cost, within budget | spending policies, Copilot Dashboard | Business value, Cost | 03, 09 | business owner | cost owner, program lead |
| O5 | Capabilities built once, reused, and kept current | Extensions reused across teams; new capabilities adopted deliberately | Microsoft Agent 365 registry, release preferences | Reuse, Quality | 02, 06, 11 | platform owner | enterprise architect, program lead |

**Validation**:
- Exactly 5 rows; names are outcomes, not platform capabilities.
- All eight KPI dimensions appear: Adoption, Business value, Quality, Security and compliance, Reliability, Cost, Reuse, and Governance.
- Delivering sections together cover 02 to 11.
- One accountable owner per row, and at most two contributors per row.
- No numeric targets, thresholds, or prices.
- Owners are consistent with section 04 decision rights, section 09 dimension owners, and section 11's currency owner (research R5).
- Every row names two or three realizing Microsoft products or capabilities, with names verified against the glossary and the section 02 catalog (constitution Principle I); desired outcomes stay within about 10 words.

## Organizational objective

Fields: placeholder name in angle brackets, related strategic objectives (one or more), KPI dimension, wave outcome.

Example row of the goal-mapping chain:

| Organizational objective | Strategic objective | KPI dimension (section 09) | Wave outcome (section 07) |
|---|---|---|---|
| `<organizational objective, for example faster customer response>` | O1 Better everyday work | Adoption, Business value | `<wave outcome with baseline>` |

**Validation**: The example uses placeholders only. Section 01 states no organization-specific objectives. The chain links [section 09](../../docs/09-measurement-kpis/kpi-catalog.md) and [section 07 adoption strategy](../../docs/07-adoption-change/adoption-strategy.md).

## Guiding principles

Fields: number, name, one-line statement, applied by (section 02 platform principles and decision records), poster products (one to three realizing Microsoft products, shown on the poster's principle chip; constitution Principle I).

| # | Name | Statement | Applied by | Poster products |
|---|---|---|---|---|
| 1 | Outcomes before licenses | Every rollout serves a business outcome | Observable by default (DR-100); DR-076 | Copilot Dashboard |
| 2 | Trust first | Zero Trust and least privilege by default; permissions are the boundary, and the Control plane is on from the first pilot | Permissions are the boundary (DR-058, DR-062); A Control plane from the first pilot (DR-013, DR-057, DR-117, DR-132) | Microsoft Entra, Microsoft Purview, Microsoft Agent 365 |
| 3 | People, not deployment | Adoption is a change program for every role | DR-076, DR-077 | Viva Engage, Copilot Chat |
| 4 | Build once, reuse everywhere | One platform for both experiences; reuse before build | One platform, two experiences (DR-008, DR-087); Reuse before build (DR-085, DR-087, DR-090) | Microsoft Agent 365 registry, Copilot connectors |
| 5 | Evidence before scale | Stages advance on measured evidence | Off until evaluated (DR-037, DR-114, DR-123); Observable by default (DR-100) | usage reports, Copilot Dashboard |
| 6 | Current by design | New capabilities stay off until evaluated, then are adopted deliberately | Off until evaluated (DR-037, DR-114, DR-123); DR-118, DR-120, DR-121 | Message center, release preferences |

**Validation**: Every principle's poster products are glossary names verified against the section 02 catalog, and appear only on the poster. Every principle names at least one platform principle or decision record. All six section 02 platform principles appear in the Applied by column. The decision record ids link to the [decision log](../../docs/12-appendix/decision-log.md).

## Stakeholder groups

Fields: group, canonical roles, desired outcome (traced to objectives), starting pages (two or three, each with the question it answers).

| Group | Roles | Desired outcome (objectives) | Starting pages |
|---|---|---|---|
| Leadership and sponsors | executive sponsor, AI council | A program that proves value within the risk appetite (O3, O4) | [02 overview](../../docs/02-target-architecture/index.md): how it fits together; [04 Operating model](../../docs/04-governance-operating-model/operating-model.md): who decides; [10 overview](../../docs/10-roadmap-maturity/index.md): when to advance |
| Business and finance | business owner, cost owner, finance partner | Value proven per scenario, with spending under control (O4) | [09 Value measurement](../../docs/09-measurement-kpis/value-measurement.md): how to prove value; [03 overview](../../docs/03-licensing-and-cost/index.md): what it costs; [07 Adoption strategy](../../docs/07-adoption-change/adoption-strategy.md): which outcomes waves serve |
| Program and adoption | program lead, adoption champion, business-unit governance lead | Every employee uses Copilot and Cowork well (O1) | [07 overview](../../docs/07-adoption-change/index.md): how to drive adoption; [10 Roadmap planning](../../docs/10-roadmap-maturity/roadmap-planning.md): what happens when; [10 Federation](../../docs/10-roadmap-maturity/federation.md): how business units take part |
| Architecture, platform, and makers | enterprise architect, platform owner, maker/developer | Capabilities built once, reused, and delegated safely (O2, O5) | [02 overview](../../docs/02-target-architecture/index.md): the architecture; [06 overview](../../docs/06-extensibility/index.md): how to build and publish; [08 overview](../../docs/08-integration-workflows/index.md): how to connect systems |
| Security, compliance, and operations | security and compliance reviewer, operations and support | A trusted, compliant, reliable service (O3, O2) | [05 Control baseline](../../docs/05-security-compliance-responsible-ai/control-baseline.md): controls before the pilot; [05 Incident response](../../docs/05-security-compliance-responsible-ai/incident-response.md): when something goes wrong; [11 overview](../../docs/11-continuous-evaluation/index.md): how changes are evaluated |

**Validation**:
- All thirteen canonical roles appear exactly once.
- Each outcome traces to at least one objective.
- Each group has two or three starting pages, each with a question.
- Starting pages together reach sections 02 to 11.
- Links on the page are relative to `docs/01-vision-and-scope/`; the links above are relative to this spec folder.

## Scope items

Fields: category, statement, home section, source and status (product facts only).

| Category | Statement | Home | Source and status |
|---|---|---|---|
| In scope | Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork for work or school accounts on any supported client, and the Microsoft products and organization-built parts that extend, ground, control, and observe them | [02 Logical architecture](../../docs/02-target-architecture/logical-architecture.md) | S-020, S-021 (Cowork work or school GA) |
| Out of scope | Copilot Studio as a design basis (scope label only) | [02 Context and capabilities](../../docs/02-target-architecture/context-and-capabilities.md); DR-003 | – |
| Out of scope | Personal Microsoft accounts, including Cowork for personal accounts and the consumer Copilot app | DR-139 | S-021 |
| Out of scope | Other Copilot-branded products: GitHub Copilot, Microsoft Security Copilot, Copilot in Dynamics 365 and Power Platform | DR-139 | S-555, S-556, S-557 |
| Out of scope | Other AI platforms, except where the Control plane discovers, governs, or blocks them as AI outside the platform | [02 Data, identity, and security flows](../../docs/02-target-architecture/data-identity-security-flows.md) | – |
| Out of scope | Organization-specific decisions and data | Organization-specific annex | – |
| Assumption | The Microsoft commercial cloud | – | – |
| Assumption | One production tenant | [08 Tenant and environments](../../docs/08-integration-workflows/tenant-and-environments.md) | – |
| Assumption | License baseline: Microsoft 365 E5 plus Microsoft 365 Copilot; Microsoft Agent 365 or Microsoft 365 E7 for the Agentic enterprise stage | [02 Solution architecture](../../docs/02-target-architecture/solution-architecture.md) | S-024, S-069 |
| Caveat | Government clouds: features and availability differ for Copilot and Cowork; see Known limitations | Deferred to 12-appendix | S-023, S-553, S-549, S-224 |
| Caveat | Organizations without the assumed licenses: the vision holds; E3 fallbacks in section 05 and plans in section 03 | [05 Control baseline](../../docs/05-security-compliance-responsible-ai/control-baseline.md), [03 Purchasing and bundles](../../docs/03-licensing-and-cost/purchasing-and-bundles.md) | – |
| Status of facts | Product facts are verified on Microsoft Learn on the dates in the source register; preview and limited items are labeled | [Source register](../../docs/12-appendix/source-register.md) | – |

**Validation**:
- The scope agrees with section 02's scope boundary and DR-003.
- The 10 sample requests in [quickstart.md](./quickstart.md) can be classified from this table and "How to use this North Star".
- On the page, the rows may be merged per category to stay within the word budget.
- Caveats are brief and cite source ids; dated product status appears once, under Known limitations (analysis decision 2026-11-26).

## Known limitations

The one home of dated product status on the page.

| Statement | Source |
|---|---|
| Cowork for personal accounts is in preview (verified 2026-11-26) | S-021 |
| Government clouds: Copilot in GCC, GCC High, and DoD with differing features and later releases; Cowork in GCC as Frontier, not documented for GCC High and DoD; no OpenAI-operated models, Frontier, or Deferred release (verified 2026-11-26) | S-023, S-553, S-549, S-224 |
| Microsoft Agent 365 is generally available for the Commercial segment (verified 2026-11-24) | S-024 |
| Learn names the work app "Microsoft Copilot" and the chat "Microsoft Copilot Chat"; the glossary names are kept (verified 2026-11-26) | S-020 |
| The case for change figures are Microsoft-reported survey results from May 2026, not North Star targets | S-554 |

## Maturity stage summary

| Stage | What it achieves (one line) | Poster capability (section 10) |
|---|---|---|
| Foundation | Taxonomy, risk tiers, architecture, operating model, and data readiness agreed | Copilot Chat for all employees |
| Controlled pilot | Scenarios validated with named pilot groups | Microsoft 365 Copilot, Copilot Cowork, and agents for pilot groups |
| Production | Repeatable scenarios run as a supported service | Pay-as-you-go agents for all users |
| Scale | Business units deliver with reusable components | Organization-wide launch |
| Agentic enterprise | Bounded multi-step work delegated across systems within autonomy limits | Unattended agent work, with Microsoft Agent 365 |

**Validation**: The stage names match section 10. No criteria, evidence, durations, or targets appear. The poster capability comes from the capabilities column of the section 10 overview and appears only on the poster (constitution Principle I). The AI council advancing stages at stage gates links [section 10](../../docs/10-roadmap-maturity/index.md).

## First moves (Recommendations)

| # | First move | Home |
|---|---|---|
| 1 | Name the executive sponsor and the AI council | [04 Operating model](../../docs/04-governance-operating-model/operating-model.md) |
| 2 | Map the organizational objectives to the five strategic objectives | This page; [07 Adoption strategy](../../docs/07-adoption-change/adoption-strategy.md) |
| 3 | Set the Foundation stage scope and its stage gate | [10 Stage criteria](../../docs/10-roadmap-maturity/stage-criteria.md) |
| 4 | Fix oversharing before the first wave | [05 Oversharing remediation](../../docs/05-security-compliance-responsible-ai/oversharing-remediation.md) |
| 5 | Turn on measurement from day one | [09 KPI catalog](../../docs/09-measurement-kpis/kpi-catalog.md) |

## Visuals

| Id or file | Kind | Place | Content |
|---|---|---|---|
| `images/vision-hero.svg` | Illustration | Under the H1 | Destination motif (research R11) |
| `diagrams/vision-on-a-page.drawio.svg` (early image) | Product-specific image | Key considerations, after the case for change | Same file as D-01-02, with its own alt text and a one-line caption pointing to D-01-02 |
| `images/outcomes-for-people.svg` | Illustration | Next to the stakeholder group table | People benefiting motif |
| `images/journey-to-the-north-star.svg` | Illustration | Journey block | Path motif |
| D-01-01 "From vision to outcomes" | Generic Mermaid | `## Diagrams` | Research R10 |
| D-01-02 "Vision on a page" | Product-specific `.drawio.svg` | `## Diagrams` | Research R10 |

**Validation**: Every visual has alt text or a title, a caption, and grayscale legibility. Diagrams have a Legend, Caption, Description, and Sources; D-01-02 also has a Steps list. There are no model-drawn icons.
