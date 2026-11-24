# Research: Roadmap and Maturity

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md)

Sources: three research passes fetched directly from Microsoft Learn, adoption.microsoft.com, and microsoft.com on 2026-11-24 (admin controls for staged enablement; adoption and maturity guidance; gate evidence from Microsoft Agent 365, Microsoft Purview, and Microsoft Entra), plus a review of sections 03 to 09 and the appendix registers. Register ids are cited where a page is already registered; new ids start at S-484. Every product fact below is verified 2026-11-24 unless a date is given.

Decision format: **Decision** (what is chosen), **Rationale**, **Alternatives considered**.

## R1 – Page structure

- **Decision**: Rewrite the overview and add eight flat pages in `docs/10-roadmap-maturity/`, one reader question each, in reading order:

  | Page | Reader question | Stories and requirements |
  |---|---|---|
  | `index.md` | Where are we going, and which page answers my question? | FR-002, FR-026 |
  | `stage-criteria.md` | What must be true to leave each stage? | US1, US2; FR-007, FR-020 |
  | `maturity-assessment.md` | Which stage are we in, and what is missing? | US1; FR-008, FR-009 |
  | `gate-reviews.md` | How is a gate decided and recorded? | US2; FR-010 |
  | `evidence-packs.md` | What goes into the evidence pack for the next gate? | US2; FR-011, FR-024 |
  | `roadmap-planning.md` | How do we build and keep the roadmap? | US3; FR-012, FR-013 |
  | `capabilities-and-controls.md` | When can we turn on a capability, and which controls must be on? | US4; FR-014 to FR-017 |
  | `federation.md` | How do business units and regions join, and in which order do integrations roll out? | US5; FR-018, FR-019 |
  | `sustain-and-revert.md` | What happens after a stage is reached, after an incident, or after a Microsoft change? | US6; FR-021 to FR-023 |

- **Rationale**: The 008 pattern (overview plus eight pages) keeps each page near 900 words; the five-stage criteria need one place (SC-007), and the evidence pack template is long enough to stand alone. The Microsoft controls per stage sit with the capability unlock table because each capability names its prerequisite controls; the platform evidence (FR-024) sits with the evidence packs because it answers "what proves the gate".
- **Alternatives considered**: One page per stage (splits each dimension across five pages and breaks the side-by-side gate view); gate reviews and evidence packs on one page (over 1,500 words); a separate integration rollout page (the sequence is short and belongs with business-unit federation and the regulated-unit example).

## R2 – Naming and terms

- **Decision**: Glossary changes:
  - new terms: stage criterion, evidence clause, criterion level, gate condition, placement decision, target confirmed, targeted re-check (avoid "re-gate"), scoped revert, organization revert, fast track;
  - updated terms: "Stage gate" (decision options now include placement, advance with conditions, target confirmed, scoped revert, and organization revert; named by the stage it closes); "Maturity stage" (adds the typical duration as a planning estimate);
  - new canonical role: executive sponsor (sponsors the program, sits on the AI council, accepts the overall residual risk at each gate). Section 04 already names the role inside the AI council [S-094], and Microsoft's agentic center of excellence lists "Executive sponsor" among its roles [S-094].
- **Gate names**: a gate takes the name of the stage it closes; pages write it in full at first mention ("the Production gate, from Production to Scale").
- **Microsoft names**: "Microsoft Copilot Roadmap" (formerly Microsoft 365 Roadmap) [S-487]; "Data Security Posture Management (DSPM)" for the new GA version, "DSPM for AI (classic)" only where a page still uses it [S-491]; "Agent Builder" kept (section 06 rule); the admin center agent area is "Agents" with "User access", "Sharing", and "Agent and plugin access" settings [S-087].
- **Rationale**: The spec decisions introduce states and results that readers must recognize across sections 04, 07, and 09; one glossary entry each avoids synonyms.
- **Alternatives considered**: Defining terms only on section 10 pages (other sections cite the gate results); "re-gate" (rejected in the spec).

## R3 – Stage criteria (US1, US2; FR-007, FR-020)

- **Decision**: One table per stage on `stage-criteria.md`, with a cross-cutting row for KPI and gate-level criteria and one evidence clause per dimension. Existing clauses keep their meaning (other sections link them); changes are limited to the spec decisions:

  | Stage | Dimension | Clause (changes in bold) | Level | Producing page |
  |---|---|---|---|---|
  | Foundation | Cross-cutting | Architecture and policies approved; pilot scope risk-assessed; SEC-L and COS-L meet thresholds; audit and cost controls tested | Organization | 04, 05, 09 |
  | Foundation | Cost | persona entitlement plan, cost owners named | Organization | 03 entitlements |
  | Foundation | Governance | bodies, charter, and risk tiers approved | Organization | 04 monitoring and improvement |
  | Foundation | Security | baseline controls in place, Conditional Access tested in report-only, **agent access test recorded** | Organization | 05 control baseline; this section (capabilities) |
  | Foundation | Extensibility | extension types and maker personas agreed | Organization | 06 maker enablement |
  | Foundation | Adoption | adoption strategy and wave plan approved | Organization | 07 measuring adoption |
  | Foundation | Integration | network and identity runbooks verified; integration inventory started | Organization | 08 overview |
  | Foundation | **Measurement** | **baselines recorded (VAL-L); minimum KPI set and stage thresholds set** | Organization | 09 value measurement, targets |
  | Controlled pilot | Cross-cutting | Outcome targets met (VAL-O); no unresolved critical findings (SEC-O); cost forecast validated (COS-O); owners accept risk | Business unit | 09, 05, 03 |
  | Controlled pilot | Cost | pilot spending policy with alerts, forecast**; pay-as-you-go billing policy with budget and alerts where pilot groups use metered agents** | Business unit | 03 spending policies |
  | Controlled pilot | Governance | approvals within target times, pilot oversharing remediated**, including the sources of pilot connectors** | Business unit | 04 monitoring and improvement |
  | Controlled pilot | Security | Conditional Access enforced for the pilot group, pilot wave closed, labeling baseline on | Business unit | 05 |
  | Controlled pilot | Extensibility | catalog live, pilot extensions recorded with tier | Business unit (the catalog part met with the organization's catalog evidence) | 06 maker enablement |
  | Controlled pilot | Adoption | pilot wave closed, **an active champion in every pilot team** | Business unit | 07 measuring adoption |
  | Controlled pilot | Integration | pilot integrations recorded with owner, tier, and reference design | Business unit | 08 overview |
  | Controlled pilot | **Measurement** | **pilot value study closed with labeled results; KPI extract complete for the named KPIs** | Business unit | 09 value measurement, reviews |
  | Production | Cross-cutting | Two stable release cycles (REL-L, REL-O); tested rollback; operational acceptance; audit evidence complete (SEC-O) | Organization | 06, 08, 05 |
  | Production | Cost | monthly showback, license reclamation active | Organization | 03 |
  | Production | Governance | registry owners complete, exceptions within expiry | Organization | 04 |
  | Production | Security | Conditional Access enforced for all users, incident containment tested, audit retention verified | Organization | 05 |
  | Production | Extensibility | pipeline live for Medium and High, threat model applied | Organization | 06 |
  | Production | Adoption | light track open, pilot and one further wave closed, support targets met, **an active champion in every team of each live wave** | Business unit | 07 |
  | Production | Integration | tier service levels monitored, recovery tested, inventory complete | Organization | 08 |
  | Production | **Measurement** | **consolidated measurement data store running, with snapshots of short-history sources** | Organization | 09 data foundation |
  | Scale | Cross-cutting | Several business units deliver without weakening controls; GOV-O within threshold; inventory reconciles; cost and value reviewed (VAL-O, COS-O) | Organization | 04, 09 |
  | Scale | Cost | unit cost per successful task, optimization review held | Business unit | 03 |
  | Scale | Governance | business-unit governance leads active, recertification on schedule | Business unit | 04 |
  | Scale | Security | regulated-unit pattern applied | Business unit | 05 |
  | Scale | Extensibility | shared templates reused, retirement tested, Agent Builder sharing widened | Organization | 06 |
  | Scale | Adoption | organization-wide launch done, re-enablement running, **champion ratio met across the wave program** | Business unit | 07 |
  | Scale | Integration | shared hosting platform and reference designs reused across units | Organization | 08 |
  | Scale | **Measurement** | **reporting views live for the six audiences** | Organization | 09 reporting views |
  | Agentic enterprise | Cross-cutting | Agentic processes improve outcomes within approved risk and cost limits and stay reversible and accountable; reviewed annually | Organization | 09, 04 |
  | Agentic enterprise | Cost | total cost per extension reviewed | Organization | 03 |
  | Agentic enterprise | Governance | High-tier agents recertified quarterly | Organization | 04 |
  | Agentic enterprise | Security | High-tier impact assessments current | Organization | 05 |
  | Agentic enterprise | Extensibility | High tier red-teamed at recertification | Organization | 06 |
  | Agentic enterprise | Adoption | Cowork module, Frontier subset, **and Scale champion coverage** sustained | Business unit | 07 |
  | Agentic enterprise | Integration | High-tier workflow designs current; containment playbooks tested | Organization | 08 |
  | Agentic enterprise | **Measurement** | **agentic scenarios measured in value studies and reviewed annually** | Organization | 09 value measurement |

- **Class rule**: security and compliance, reliability (REL), and governance criteria, and every mandatory control, are control criteria; the rest are "other" and may be gate conditions (FR-010). Each stage's mandatory controls are listed as control criteria of its own gate (a mandatory controls row per stage table), so a gate checks them with the stage's exit criteria, and placement checks them for every stage (analysis decision 2026-11-24).
- **Baselines move**: "baselines recorded (VAL-L)" moves from the Foundation cross-cutting row to the Foundation measurement clause; its meaning is kept and no other section quotes it (analysis decision 2026-11-24). The Scale measurement clause leaves out the value-to-cost calculation, which stays optional in section 09; the Scale cross-cutting criterion "cost and value reviewed" covers the review (analysis decision 2026-11-24).
- **Testable definitions** (one table, North Star default, adjustable): several business units (at least three, or all in scope; each with a governance lead, own scenarios or extensions, no control KPI in act, no open High-tier exception); two stable release cycles (two consecutive monthly releases through the section 06 pipeline with REL-L and REL-O on track, no unplanned rollback, no critical incident from the release); operational acceptance (operations and support sign a handover of incident runbooks (05), monitoring and tier service levels (06, 08), support model and service desk path (07), and a tested rollback; the business owner co-signs); agentic processes within limits (VAL-O on track for agentic scenarios, COS-O within budget, block and access removal tested within the last 12 months, every High-tier agent recertified). The Production release criteria ("two stable release cycles" and "pipeline live for Medium and High") are not applicable when the extension and integration inventory holds no Medium- or High-tier item, confirmed by the AI council, and apply again from the first such release; the pipeline-dependent Production mandatory controls (dev, test, and production separation; release approval; regression, adversarial, and security testing) follow the same rule (analysis decision 2026-11-24).
- **Mandatory controls by stage** keep the current column, as a mandatory controls row per stage table, and each row includes "section 05 baseline controls for this stage in place, for the risk tiers in use" (section 05 assigns 5 controls to Foundation, 7 to the Controlled pilot, and 2 tier-dependent controls to Production; a control whose minimum tier isn't in use is not applicable with inventory proof) (analysis decision 2026-11-24); a control already shown by a clause reads "evidenced by the <dimension> clause", and one pack item satisfies both (analysis decision 2026-11-24); plus: Foundation adds "agent access off outside the platform test group" and "Copilot settings reviewed"; Agentic enterprise "runtime risk monitoring" is realized through Microsoft Agent 365 risk signals, which need a Microsoft 365 E7 or Agent 365 license [S-082].
- **Objectives**: Controlled pilot becomes "Validate scenarios with named groups: built-in capabilities, skills-only plugins, agents, Cowork, prebuilt connectors, and custom integrations for named pilot groups" (decision record; replaces "built-in capabilities and skills-only plugins first").
- **Clause labels**: sections 06 (`maker-enablement.md`) and 08 (`index.md`) quote unchanged clauses; section 08 capitalizes the first letter, which the match rule allows. Section 07 (`measuring-adoption.md`) quotes the adoption clauses, four of which change (champion coverage), so its labels change in the same commit. Section 04's table quotes no clause text.
- **Champion coverage numbers**: section 09 `targets-and-thresholds.md` gets one ADO-L row "Champion coverage per team" (pass or fail; Controlled pilot and Production: every team in a live wave; Scale and Agentic enterprise: section 07 ratio met; band 0); section 07 stays the home of the ratio.
- **Rationale**: Minimal change keeps the links from sections 03 to 09 valid; the measurement dimension comes from section 09 commitments (baselines at Foundation; scorecard as evidence of record before Production; store from Production) [section 09].
- **Alternatives considered**: Rewriting all clauses for style (breaks the quoted labels and the meaning other sections rely on); a separate champion criterion (the spec puts it in the adoption clause).

## R4 – Maturity assessment (US1; FR-008, FR-009)

- **Decision**: `maturity-assessment.md` gives the method as numbered steps (scope; collect evidence per criterion; mark met, not met, or not applicable; record gaps with owner, producing page, and roadmap item; propose placement or confirm the stage; the AI council receives the result), the record table, the trigger and scope table, the placement rule (count from Foundation), the not applicable rule, criterion levels for business-unit assessments, and a worked example: the SC-001 sample organization (Copilot Chat for everyone, 300 Microsoft 365 Copilot licenses in two business units, Cowork off, audit on, no oversharing assessment) is placed in Foundation; its licenses are brought under Foundation controls or recorded as exceptions.
- **Microsoft guidance used**: the Microsoft Copilot readiness report shows technically eligible users and "suggested candidates" for pilots (top 25% of non-licensed users by app use) [S-157]; it covers Microsoft 365 Copilot licensing only, not Copilot Chat or Cowork, and is not available in government clouds (stated as a limitation). Microsoft's Agentic AI adoption maturity model may inform the yearly assessment as a diagnostic only [S-484] (see the overview decision below).
- **Rationale**: Exit criteria only, no score, matches the spec and Microsoft's own advice for its model: "Don't use the maturity model to create a single overall score" [S-484].
- **Alternatives considered**: A maturity score (rejected in the spec); a separate questionnaire (duplicates the criteria).

### Overview: Microsoft's maturity model (plan decision 2026-11-24)

- **Decision**: The overview names Microsoft's Agentic AI adoption maturity model once as a Microsoft diagnostic (five levels: 100 Initial, 200 Repeatable, 300 Defined, 400 Capable, 500 Efficient; five pillars: AI strategy and experience, business strategy, AI governance and security, technology and data, organization and culture) [S-484], with an indicative reference table: Foundation 100 to 200, Controlled pilot 200, Production 300, Scale 400, Agentic enterprise 400 to 500. The table is labeled a North Star interpretation; Microsoft assesses levels per pillar, and the Foundation gate already asks for some Level 300 traits (an executive sponsor, a formal strategy and governance model). It may inform the target stage and the yearly assessment; it is never a gate criterion. The North Star stages stay a North Star design; no Microsoft 365 Copilot-specific maturity model exists (verified 2026-11-24). DR-037's context ("No Microsoft source defines a maturity model") is amended by a new decision record.
- **Rationale**: User decision; the model covers Microsoft Copilot experiences and agents, so readers will compare.
- **Alternatives considered**: No mention (misleading); mapping as gate criteria (Microsoft says diagnostic, not scorecard).

## R5 – Gate reviews (US2; FR-010)

- **Decision**: `gate-reviews.md` holds the gate process (prepare at the monthly program review; decide at the quarterly steering review or an extra AI council review; the AI council decides every gate, including business-unit gates and fast tracks), the decision options table (seven results), the conditional advance rule, the gate names rule, gate risk acceptance (business owners' section 04 acceptances linked; residual risk rated by the security and compliance reviewer; accepted by the executive sponsor), and the record (AI council decision record; section 12 decision log for changes to the model). Gate scope (analysis decision 2026-11-24): a gate checks the exit criteria and mandatory controls of the stage it closes, plus the mandatory controls of all earlier stages. Edge case: when the executive sponsor or the AI council changes, decision rights are confirmed again under section 04 before the next gate. The section 09 gate hold rule and its release path are linked, not restated.
- **Microsoft context**: Microsoft's Cowork implementation guidance uses exit gates per workflow with go, hold, or pivot decisions and a pilot charter (scope, window, baseline, thresholds, decision) [S-284]; these run inside a wave for each Cowork workflow and feed the integration and adoption evidence; they are not stage gates.
- **Rationale**: One home for gate mechanics; section 04 stays the home of forums and decision rights, section 09 of the hold rule.
- **Alternatives considered**: Gate process on the overview (overloads it).

## R6 – Evidence packs (US2; FR-011, FR-024)

- **Decision**: `evidence-packs.md` holds one template table per gate (Foundation, Controlled pilot, Production, Scale) plus short variants for placement and target confirmed; the KPI extract layout (one row per named KPI, grouped by dimension, section 09 fields); evidence age; privacy and retention; and the platform evidence table:

  | Platform | Evidence for the gate | Facts (status) |
  |---|---|---|
  | Microsoft Agent 365 | Registry export with owner, publisher, status, and channel; count of agents without owners; blocked agents | Registry and governance actions are core capabilities included with the Microsoft cloud subscription; the Graph registry API, Agent Map, risk signals, and third-party usage insights need Agent 365 (E7 or stand-alone) [S-081], [S-082]; export to CSV with more than 30 columns per agent [S-082]; GA for the commercial segment, per user [S-024] |
  | Microsoft Purview audit | Audit sample: search criteria (date range, operations such as `CopilotInteraction`, record types), date, "Total results" count, result | Audit (Standard) keeps 180 days; Audit (Premium) keeps Copilot records 180 days by default and up to one year with a retention policy (10 years with the add-on) [S-103], [S-454]; the search range is at most 180 days [S-488] |
  | Microsoft Purview DSPM | Data risk assessment export for the top 100 sites (weekly default) and custom assessments; counts of sensitive items and anyone links | New DSPM GA since May 2026; "DSPM for AI (classic)" is the old version [S-491], [S-106], [S-112]; custom assessment results expire after 30 days, so export them into the pack |
  | SharePoint Advanced Management | Site permission state reports, site access review completion | Included with a Microsoft Copilot license [S-092]; reports with per-user counts stay out of the pack |
  | Microsoft Purview DLP | DLP policy for the "Microsoft Copilot, Copilot Chat, and Copilot Cowork" location in simulation, then on; alert counts | Location renamed; prompt protection in preview [S-101] |
  | Microsoft Entra | Conditional Access in report-only (Foundation) and enforced (pilot group, all users); access review completion | Report-only results in sign-in logs [S-490]; the insights workbook needs Entra ID P1 and Log Analytics and filters by user, not group [S-465]; access review history downloads as CSV for 30 days, per user, so the pack holds counts only [S-489]; access reviews need Entra ID Governance or Entra Suite, some capabilities P2 [S-202] |
  | Microsoft Entra Agent ID | Agent identities with sponsors for High-tier agents (section 05) | GA; extending Entra security features to agents needs Agent 365 [S-116] |

- **Earlier stages' mandatory controls** (analysis decision 2026-11-24): one pack item; controls with a section 09 control KPI are evidenced by its status in the KPI extract; controls without a KPI by a dated confirmation from the platform owner and the security and compliance reviewer within 90 days; a control KPI in act or without data holds the gate under the section 09 rule.
- **Owner-supplied evidence** (analysis decision 2026-11-24): where Microsoft offers no report (for example Cowork coverage gaps), the producer supplies the evidence with an acceptance rule, as in section 09; the pack has a row for it.
- **Evidence age, privacy, retention**: North Star defaults from the spec (90 days for readings; approvals valid until changed; group-level only; audit sample as metadata; 3 years).
- **Rationale**: Every platform item is evidence a reviewer can check without per-user data; licenses link section 03.
- **Alternatives considered**: Screenshots as evidence (not checkable); raw exports (privacy rule).

## R7 – Roadmap (US3; FR-012, FR-013)

- **Decision**: `roadmap-planning.md` holds the workstream table (five owners), roadmap item fields, the three horizons, target stage, typical durations (planning estimates; consistent with the section 07 pilot wave of 6 to 8 weeks plus the section 09 outcome window in weeks 9 to 12, and two monthly release cycles in Production; Microsoft publishes no program stage durations, verified 2026-11-24, analysis decision 2026-11-24), the critical-path dependency table (from FR-013, each with its requiring page), roadmap review and change, roadmap communication, and planning ahead for Microsoft changes:
  - Message center gives at least 30 days' notice for changes that need admin action and tags major updates and deferred features [S-222];
  - the Microsoft Copilot Roadmap lists features as in development, rolling out, or launched, with dates subject to change and rollout starts that reflect Standard release [S-487];
  - Microsoft 365 Copilot release notes describe gradual rollout within a tenant [S-220].
- **Microsoft adoption phases**: stated once: Microsoft's adoption phases run inside each wave (section 07). Microsoft's current adoption site and Learn table of contents use Plan, Implement, Adopt, Manage, Improve, while the Success Kit decks keep Get ready, Onboard & engage, Deliver impact, Extend & optimize (verified 2026-11-24); section 07 maps the waves to the four-phase names, so the new vocabulary becomes a revalidation item for section 07, not a section 10 restatement.
- **Rationale**: The roadmap is the program lead's planning artifact; Microsoft change monitoring stays in section 11 (placeholder) and is linked.
- **Alternatives considered**: Organization-specific calendars (out of scope; section 07 template).

## R8 – Capabilities and controls by stage (US4; FR-014 to FR-017)

- **Decision**: `capabilities-and-controls.md` holds the capability unlock table, the autonomy rule, the Microsoft controls by stage table, and the release audiences table. Facts per capability:

  | Capability | Pilot groups | Waves or all users | Key facts |
  |---|---|---|---|
  | Copilot Chat (prompts) | – | Foundation, all employees | Available to Microsoft 365 users; pinned by default and can no longer be unpinned (since January 2026) [S-493]; Copilot settings in the admin center [S-486] |
  | Agents in Copilot Chat (prebuilt, custom, Agent Builder) | Controlled pilot | Production | User access: All users, No users, or Specific users or groups [S-087]; agents grounded in instructions and public websites are included with Copilot Chat, agents on tenant data are pay-as-you-go [S-485]; creation can't be disabled separately while agents are on [S-265]; Researcher and Analyst sit outside agent settings and need a Microsoft 365 Copilot license [S-083] |
  | Pay-as-you-go Copilot Chat agents | Controlled pilot | Production | Off by default; billed to an Azure subscription [S-066]; billing policy scoped to all users or one group [S-492]; the budget is not enforced, alerts are |
  | Microsoft 365 Copilot (licensed) | Controlled pilot | Production waves | Group-based licensing (section 03) |
  | Skills-only plugins (catalog, Low tier); personal skills | Controlled pilot | Production | Catalog per section 06; personal skills ("Only you" in Cowork, personal skills in Copilot Chat) stay outside the catalog and come with Copilot Chat (Foundation) and Cowork access (Controlled pilot), because no single tenant setting turns them off (section 06; analysis decision 2026-11-24) |
  | Copilot Cowork | Controlled pilot | Production waves | GA for work accounts; access only through a spending policy that selects Cowork; a tenant-wide policy at any limit grants access [S-045], [S-006]; default setup targets all users, so customize it before activation [S-064] |
  | Prebuilt connectors (Copilot connectors, Cowork connectors) | Controlled pilot | Production | Integration record, owner, risk tier, tier approval, source permissions reviewed (spec) |
  | Custom integrations (MCP servers, custom-engine agents, connector back ends, automation workflows) | Controlled pilot | Production, once the section 06 pipeline is live | Section 08 records and reference designs |
  | Multi-step or scheduled work with approval (Medium) | Controlled pilot | Production | Section 04 autonomy criterion |
  | Unattended work (High) | – | Agentic enterprise | Runtime risk monitoring needs Agent 365 risk signals (E7 or Agent 365) [S-082] |

- **Controls mapping** (analysis decision 2026-11-24): the Microsoft controls by stage table maps the `stage-criteria.md` mandatory controls and clauses to Microsoft settings and adds no gate criterion; other settings are labeled "recommended, not a gate criterion".
- **Foundation agent access (plan decision 2026-11-24)**: User access set to "Specific users or groups" with only the platform team's test group; Agent Builder sharing "No users"; pay-as-you-go billing off; evidence is a recorded tenant test with an unlicensed and a licensed test account; a failed test becomes a section 04 exception with compensating controls (no org-wide sharing, weekly registry review). Reason: Microsoft does not document whether User access covers unlicensed Copilot Chat users or stops Agent Builder creation (gap).
- **Agent 365 licensing by stage**: the core registry and block are available at every stage [S-081]; section 05 already requires agent identities with sponsors and runtime protection for High-tier agents from Production with Agent 365 (fallback: manual registry review); at Agentic enterprise the fallback no longer meets "runtime risk monitoring", so Agent 365 (E7 or stand-alone, section 03) is required for users of unattended agents.
- **Release audiences**: Frontier (preview; tenant setting scoped to all users or specific users and groups; newly published Frontier agents only for enrolled users since 2026-03-29; doesn't override agent settings; no SLA or HIPAA BAA) [S-223] only for named pilot groups and the section 07 Frontier subset, kept away from regulated data (section 07); Standard release by default; Deferred release delays deferred-eligible major updates about 30 days for listed services (Outlook, OneDrive, SharePoint, Office for the web, Teams, the admin center), with up to 10,000 user or group exceptions; Microsoft doesn't document that it covers Copilot Chat, agents, or Cowork [S-224]; Targeted release retires in January 2027 [S-224].
- **Rationale**: Each unlock names a documented Microsoft control; gaps carry a test or an exception.
- **Alternatives considered**: Agent access via per-agent block only (doesn't cover new agents); Deferred release as a Copilot timing control (not documented).

## R9 – Federation and integration rollout (US5; FR-018 to FR-020)

- **Decision**: `federation.md` holds the stage unit rule, the business-unit entry table (Scale entry with the organization; Controlled pilot start; fast track, with the failed fast-track rule), regions as entry requirements (residency, legal, works council; sections 05 and 08), regulated units (section 05 pattern; Frontier kept away, section 07), and the integration rollout sequence by pattern and tier: built-in grounding; read-only Copilot connectors; Cowork connectors and API actions; write-capable connectors and MCP servers; custom-engine agents; multi-agent hand-offs. The financial services example builds on the section 08 compliance evidence worked example: read-only research connectors in the pilot, write-capable case actions from Production with High-tier approval, unattended reconciliation only at Agentic enterprise, regulated-unit controls applied throughout.
- **Rationale**: One place for business-unit lifecycle; the sequence reuses section 08 patterns without restating them.
- **Alternatives considered**: Integration sequence on the capabilities page (would mix the per-capability unlock table with a pattern sequence).

## R10 – Sustain, re-check, and revert (US6; FR-021 to FR-023)

- **Decision**: `sustain-and-revert.md` holds target reached and sustain checks, the re-check trigger table (risk triggers within 10 business days; planned triggers prepared monthly and decided quarterly), the major Microsoft change and policy change tests, the revert rule (hold by default; scoped revert first; organization revert only when a mandatory control fails organization-wide beyond its section 05 containment target, for example 4 hours for a Critical incident), the revert actions table, the path back, and business-unit stages in an organization revert. Revert actions and their Microsoft controls:
  - block an agent in the admin center (removes it from users; blocking a SharePoint or Foundry agent affects only Copilot Chat; blocking doesn't revoke connected-service permissions or credentials) [S-086], so also disable the agent identity in Microsoft Entra and revoke credentials [S-374];
  - remove Cowork access by removing users from every spending policy that includes Cowork [S-045];
  - narrow agent access with User access or per-agent availability [S-087], [S-382];
  - disconnect or narrow the pay-as-you-go billing policy group (users lose metered agents) [S-492];
  - pause waves (section 07).
- **Gap**: block propagation time is not documented by Microsoft (verified 2026-11-24); containment tests measure it.
- **Rationale**: Every revert action names the control that does it, so the SC-006 test can be answered.
- **Alternatives considered**: Full re-gates (rejected in the spec).

## R11 – Icons and diagrams

- **Decision**: Official sets in the ignored `docs/assets/icons/` only: Microsoft 365 generic glyphs [S-002], Microsoft Entra [S-003] (Entra ID, Entra ID Governance), Azure [S-005] (Cost Management, Entra Identity Roles and Administrators, Monitor), Power Platform [S-073] (Agent 365). No official icon exists for Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, the Microsoft 365 admin center, or Microsoft Purview (verified in earlier features; unofficial logos excluded); they use labeled neutral shapes listed in each Legend. The roadmap tool, assessment tool, and evidence pack store are the organization's choice and use neutral shapes. Diagram ids in reading order:
  - index: 01 maturity path at a glance (generic), 02 roadmap landscape: stages, Microsoft control planes, and evidence sources (product);
  - stage-criteria: 03 stage criteria anatomy (dimensions, levels, classes), 04 evidence clause production across sections 03 to 09 with Microsoft sources;
  - maturity-assessment: 05 assessment and placement flow, 06 assessment evidence from Microsoft sources;
  - gate-reviews: 07 gate decision flow with seven results, 08 gate review forums and records;
  - evidence-packs: 09 evidence pack anatomy, 10 platform evidence flow (Agent 365, Purview, Entra, admin center) into the pack;
  - roadmap-planning: 11 workstreams, horizons, and critical path, 12 Microsoft change intake (Message center, Copilot Roadmap) into the roadmap;
  - capabilities-and-controls: 13 capability unlock sequence by stage, 14 Microsoft controls by stage;
  - federation: 15 business-unit entry paths, 16 integration rollout sequence with the financial services example;
  - sustain-and-revert: 17 re-check and revert decision flow, 18 revert controls in Microsoft products.

  `maturity-controls.drawio.svg` is deleted; the diagram index rows D-10-01 and D-10-02 are replaced.
- **Rationale**: Same style and helper as sections 03 to 09 (`gen_reference.py`, session-local).
- **Alternatives considered**: Additional icon sources (no official Copilot or Purview set exists).

## R12 – Cross-section edits and registers

- **Decision** (FR-001, FR-025; minimal edits only, plus the targeted changes FR-001 lists by name):
  - deferred entries resolved: 07 `champions-and-community.md` (champion coverage, now in stage criteria and section 09); 07 `index.md` (gate evidence templates, now evidence packs); 08 `index.md` and `worked-examples.md` (integration rollout sequencing, now federation); 09 `reviews-and-actions.md` (evidence pack templates); 10 overview (new deferred entries for later features);
  - links to `stage-criteria.md` from pages that produce gate evidence: 03 `entitlements-and-license-planning.md`, `optimization-and-unit-economics.md`; 04 `monitoring-and-improvement.md`; 05 `control-baseline.md`, `compliance-and-privacy.md`, `oversharing-remediation.md`, `responsible-ai.md`; 06 `maker-enablement.md`; 07 `measuring-adoption.md`; 08 `index.md`; 09 `reviews-and-actions.md` (link to `evidence-packs.md`);
  - section 07 `measuring-adoption.md`: adoption clause labels updated word for word;
  - section 06 `release-pipeline.md`: monthly default release cadence (North Star default, adjustable) for the "stable release cycle" definition;
  - section 05 `control-baseline.md`: one sentence that a change to a control's stage or minimum tier is a stage criteria change under the section 10 criteria change control (analysis decision 2026-11-24);
  - section 09 `targets-and-thresholds.md`: ADO-L champion coverage row;
  - contributing guide: topic lookup rows for the eight pages; follow-up rows for 07, 08, 09, 10 updated; README purpose of section 10;
  - appendix: glossary (R2); source register S-484 to S-493; diagram index D-10-01 to D-10-18; decision log from DR-103; traceability (add 10 to the Observability and Adoption and enablement rows); revalidation checklist items (Gaps and Inconsistencies below).
- **New sources**:

  | Id | Title | URL | Page date |
  |---|---|---|---|
  | S-484 | Introduction to the Agentic AI adoption maturity model | https://learn.microsoft.com/en-us/agents/adoption-maturity-model/ | 2026-03-31 (updated 2026-09-30) |
  | S-485 | Manage agents in Copilot Chat | https://learn.microsoft.com/en-us/copilot/manage/manage-agents-copilot-chat | 2026-11-09 |
  | S-486 | Configure Microsoft Copilot settings in the Microsoft 365 admin center | https://learn.microsoft.com/en-us/copilot/implement/configure-copilot-admin-center | 2026-10-31 |
  | S-487 | Microsoft Copilot Roadmap | https://www.microsoft.com/en-us/microsoft-365/roadmap | not dated |
  | S-488 | Search the audit log | https://learn.microsoft.com/en-us/purview/audit-search | 2026-06-19 |
  | S-489 | Create and manage downloadable access review history report | https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-downloadable-review-history | 2026-03-12 (updated 2026-11-19) |
  | S-490 | Conditional Access report-only mode and policy insights | https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-conditional-access-report-only | 2026-06-01 |
  | S-491 | What's new in Microsoft Purview | https://learn.microsoft.com/en-us/purview/whats-new | 2026-10-16 |
  | S-492 | Configure pay-as-you-go billing for Copilot in the Microsoft 365 admin center | https://learn.microsoft.com/en-us/microsoft-365/commerce/services/pay-as-you-go-setup-copilot | 2026-07-30 |
  | S-493 | Pin Microsoft Copilot Chat in the Microsoft 365 apps | https://learn.microsoft.com/en-us/copilot/implement/pin-copilot-chat-navbar | 2026-10-20 (updated 2026-11-19) |

- **Decision records** (from DR-103): section 10 page set and single homes, including the clause label rule; widened Controlled pilot objective; assessment method and placement; gate results, names, conditions, and risk acceptance with the executive sponsor role; targeted re-check, triggers, and the major change and policy change tests; revert rule, path back, and business-unit stages; target stage, target confirmed, and durations; roadmap defaults; Foundation agent access with the tenant test; Microsoft's maturity model reference (amends DR-037); release cadence, stable release cycle, and operational acceptance; champion coverage per stage; evidence pack defaults.
- **Rationale**: Each edit is where its single home already is.
- **Alternatives considered**: Moving the stage table from the overview without leaving a pointer (36 pages link the overview; the overview keeps a stage summary and links the criteria page).

## Gaps (not documented by Microsoft, verified 2026-11-24)

- Whether the admin center "User access" setting covers unlicensed Copilot Chat users and pay-as-you-go agents, and whether "No users" stops Agent Builder creation.
- Whether Standard or Deferred release governs Copilot Chat, agents, or Cowork.
- Time for an agent block to take effect.
- A Copilot-specific Conditional Access target, and a group-scoped Conditional Access enforcement report.
- Access reviews for agent identities beyond access packages and lifecycle workflows.
- A license matrix for the new DSPM.
- Retention of Agent 365 registry, usage, and risk data.
- A Microsoft 365 Copilot-specific maturity model, and Microsoft-defined stage gates for Microsoft 365 Copilot rollouts (only Cowork workflow guidance has exit gates [S-284]).

## Inconsistencies to state on the pages

- Microsoft adoption phase names differ: Plan, Implement, Adopt, Manage, Improve (adoption site and Learn, November 2026) versus Get ready, Onboard & engage, Deliver impact, Extend & optimize (Success Kit decks) [S-151]; section 07 keeps its mapping (revalidation item).
- Researcher and Analyst "will not fall under any agent-related settings" [S-083], while the lifecycle actions page advises blocking them per agent [S-086].
- The Purview capability tables still name "DSPM for AI (classic)" while the new DSPM is GA [S-491].
- Audit (Premium) "up to one year" applies to Copilot records only with a retention policy; the default is 180 days [S-454].
- The Agent 365 Graph registry API names only a role requirement, while the service description lists it as premium [S-081].
- The Copilot agents usage report is labeled preview, while the Agent 365 service description lists basic usage insights without a preview label [S-256], [S-081].
- The registry export is described as both CSV and Excel [S-082].
- Register updates: S-265 now redirects to `/plugins/agent-builder-share-manage-agents`; S-081, S-224, S-021, S-221, S-220, and S-222 changed after registration (notes refreshed as minimal factual corrections).
