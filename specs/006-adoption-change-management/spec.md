# Feature Specification: Adoption and Change Management

**Feature Branch**: `006-adoption-change-management`

**Created**: 2026-11-19

**Status**: Draft

**Input**: User description: "In this spec I want you to focus on the Adoption and change management (07-adoption-and-change-management) aspect of implementing Microsoft 365 Copilot and Cowork within the organization. Also cover other platforms like Agent 365 or Purview if they are key for this. Document best practices, strategies, and considerations for establishing and managing adoption and change management for Microsoft 365 Copilot and Cowork within an organization. You are also allowed to completely rewrite the `docs\07-adoption-and-change-management\index.md` and redesign all diagrams in this section and even change the design or get additional icons. Consider all other later sections after this one to only contain placeholder content, with the understanding that they will be expanded and refined in subsequent specifications. You can also redesign all existing diagrams in this section to better reflect the governance operating model and its components. Align to the design from previous sections. Consider the 900 word limit to be aspirational to ensure concise and focused documentation of the governance operating model. If you go beyond this limit, ensure that the additional content adds significant value and clarity to the governance framework being described."

## Context

The North Star documentation already has a foundation for the adoption section, which lives in the folder `docs/07-adoption-change` (the description calls it `07-adoption-and-change-management`; the existing folder name is kept so that links and registers stay stable). The foundation is one overview page with goal alignment, personas and use cases, champions and the Viva Engage Copilot adoption community, training and support, communication by wave, feedback loops, a 300-person example department, and two diagrams (D-07-01 generic adoption loop, D-07-02 product-specific in the older style).

Sections 03 (licensing and cost), 04 (governance operating model), 05 (security, compliance, and responsible AI), and 06 (extensibility) are complete. They define license personas and entitlements, license review and reclamation (03); the adoption champion role, decision rights, and business-unit governance (04); acceptable use, responsible AI, data-handling defaults, and the oversharing wave closure that gates each rollout wave (05); and maker personas, templates, and the maker community (06). Several deferred entries point to section 07: industry-specific persona catalogs and user and manager notification templates for license review and reclamation (03), the maker training curriculum and community operating model (06), role-specific training curricula and use-case libraries (07), a calendar-based rollout plan (10), and communication templates for adopted features (11).

This feature turns section 07 into the single home for **how** the organization moves people from access to sustained, valuable use of Microsoft 365 Copilot and Copilot Cowork: adoption strategy and wave planning, persona-based scenarios and training, the champion network and community, communication and change management, support and feedback, and measuring and sustaining adoption. Microsoft Agent 365 (which agents people use and which to promote), Microsoft Purview (responsible use signals and protections people must understand), and Microsoft Viva (Insights, Engage, Pulse, Learning) are covered where they shape adoption. Copilot Studio remains out of scope.

## Clarifications

### Session 2026-11-19

- Q: At what level should adoption usage and sentiment be reported to managers and business owners? → A: Group level only, with a minimum group size (Microsoft's report threshold or at least 10 people, whichever is higher); per-user last-activity data is used only for the license review in section 03 by the cost owner and platform owner (North Star default, adjustable).
- Q: Must users complete a short training before they receive a Microsoft 365 Copilot (Premium) license or Cowork access? → A: Cowork access requires a short (about 30 minutes) Cowork and responsible-use module first; Premium users get onboarding within their first two weeks, tracked but not gated (North Star default, adjustable).
- Q: What champion ratio and protected time should the North Star recommend? → A: About one champion per 50 users, with at least one per team or site; 2 hours a week during a wave's first 3 months, then 2 hours a month (North Star default, adjustable).
- Q: How should rollout waves be sized and timed by default? → A: A pilot wave of 6–8 weeks with 50–300 users; then waves of about 500–2,000 users, 8 weeks each (2 weeks prepare, launch, 4 weeks support, 2 weeks review), and the next wave may start after the previous launch; once waves have proven the kit, the remaining Premium and Cowork users are enabled in one organization-wide launch (the final wave) with the same support period (North Star default, adjustable). Refined during analysis (2026-11-19): "two waves" means the pilot wave plus at least one standard wave, and the kit is stable when the last closed wave met the support targets and its review required no new template, training module, or support process (FR-008).
- Q: Should users be allowed to send in-product feedback to Microsoft, including prompts, responses, or screenshots? → A: Feedback on; content samples (prompts, responses, logs) and screenshots off by default; internal channels (champions, survey, service desk) capture detail (North Star default, adjustable). Refined during analysis (2026-11-19): in-product surveys on, Microsoft follow-up off, feedback portal at Microsoft's default, and the defaults homed as one row in the section 05 control baseline settings table (FR-017).
- Q: Should the adoption program cover all employees who have Copilot Chat (Basic), or only users with Microsoft 365 Copilot (Premium) licenses and Cowork access? → A: Everyone gets a light Copilot Chat track (self-paced basics, responsible use, community; open to all employees from the Controlled pilot stage once the Identity and access controls of the section 05 security control baseline (MFA plus compliant device through Conditional Access) cover all employees who can reach Copilot Chat, otherwise from the Production stage, when section 10 requires Conditional Access for all users; independent of waves); the full wave program (champions, scenarios, support) covers Premium and Cowork users (North Star default, adjustable).
- Q: What should happen between a user's 30-day inactivity review and the 60-day license reclamation in section 03? → A: At 30 days the user and manager get a notice plus a re-enablement offer from the champion (15-minute session or two role scenarios); at 60 days the reclamation notice follows section 03 rules (North Star default, adjustable). Refined during analysis (2026-11-19): users get the notice as a custom organizational message to inactive Copilot users; the manager notice and direct champion contact apply only when identifiable reports are approved, otherwise the group-level fallback applies (FR-018, FR-019).
- Q: What response times should the North Star set for adoption support requests? → A: How-to 1 business day; access or license 2 business days; quality issues triaged within 5 business days; data exposure or harmful output to section 05 incident response immediately (North Star default, adjustable).
- Q: Must managers in a wave be enabled before their teams launch? → A: A manager briefing (about 45 minutes) before launch is a wave readiness criterion, with at least 80% of the wave's people managers briefed (North Star default, adjustable).
- Q: Should champions be the audience that tries new features early, through Microsoft's Frontier preview program, before features reach everyone? → A: A named subset of champions (about 10%) plus the platform team is the Frontier pilot audience; they test features against the section 11 evaluation record and prepare scenarios and messages for adopted features, while everyone else stays on Standard release (North Star default, adjustable).
- Q: How should champions be recognized for their time? → A: Non-monetary recognition: the champion role in performance goals, a certificate or badge, early feature access through the Frontier subset, and sponsor recognition each quarter (North Star default, adjustable).

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Plan the adoption strategy and rollout waves (Priority: P1)

The program lead, executive sponsor, and business owners need an adoption strategy that ties each rollout wave to a business outcome, names sponsors and owners, sets readiness criteria (licenses and Cowork access, data readiness, support, communications), and sequences departments into waves that match the maturity stages.

**Why this priority**: Without a strategy and wave plan, licenses are assigned without outcomes, and the other adoption activities have nothing to attach to.

**Independent Test**: For a sample organization with five business units, a reader produces a wave plan (order, outcomes, sponsors, readiness checks, timeline, and when the organization-wide launch happens) using only the strategy and wave guidance.

**Acceptance Scenarios**:

1. **Given** an organization starting the Controlled pilot stage, **When** the program lead plans adoption, **Then** the guidance gives an adoption strategy outline (outcomes, sponsorship, scope, success measures) and a wave plan template.
2. **Given** a department proposed for the next wave, **When** readiness is checked, **Then** the guidance lists the readiness criteria (including the manager briefing for at least 80% of the wave's people managers and completion of the Cowork module for users who will get Cowork access) and links to the gating rules in other sections (license and Cowork access in 03, oversharing wave closure in 05, stage gates in 10) without restating them.
3. **Given** a request for a calendar for a specific organization, **When** the reader looks for it, **Then** the guidance provides a generic wave calendar template with example durations, labeled as an example.

---

### User Story 2 - Enable personas with scenarios and training (Priority: P1)

Business owners, adoption champions, and the adoption team need persona-based scenarios (what each role does with Copilot, Copilot Chat, Cowork, and approved agents) and a role-based training curriculum (end users, managers, champions, makers, administrators) so that enablement matches daily work and each person's entitlement.

**Why this priority**: Value comes from role-relevant use; generic training produces short-lived usage.

**Independent Test**: For five sample personas, a reader selects scenarios, the entitlement each needs (linked to section 03), and the training path, using only the persona and training guidance.

**Acceptance Scenarios**:

1. **Given** a persona, **When** enablement is planned, **Then** the guidance maps it to two or three scenarios per host (Microsoft 365 Copilot, Copilot Chat, Cowork, approved agents) and to the entitlement defined in section 03.
2. **Given** a user with Copilot Chat only, Premium, or Premium plus Cowork access, **When** training is assigned, **Then** the curriculum differs by entitlement and the guidance says which modules apply.
3. **Given** Cowork users, **When** they are trained, **Then** the curriculum covers delegating multi-step work, approving actions, credit awareness, and when not to use Cowork, consistent with section 05 acceptable use.
4. **Given** makers, **When** they are trained, **Then** the maker curriculum links the maker personas and templates in section 06.

---

### User Story 3 - Build the champion network and community (Priority: P2)

The program lead and business-unit governance leads need a champion program (selection, ratio, time allocation, responsibilities, cadence, recognition) and a community (Viva Engage Copilot adoption community, champion forum, maker community) that scales peer learning across business units.

**Why this priority**: Champions carry enablement into each team and bring feedback back; they make waves repeatable.

**Independent Test**: For a business unit of 2,000 people, a reader designs the champion network (number, selection, time, cadence, recognition) and the community channels using only the champion guidance.

**Acceptance Scenarios**:

1. **Given** a business unit, **When** champions are recruited, **Then** the guidance states selection criteria, a target ratio, protected time, and responsibilities, labeled as a North Star default where not from Microsoft.
2. **Given** the community, **When** it is set up, **Then** the guidance states the Microsoft community capability, who moderates it, and how it connects to the maker community in section 06.
3. **Given** a champion leaves or becomes inactive, **When** the network is reviewed, **Then** the guidance states how the gap is detected and filled.

---

### User Story 4 - Communicate and manage change (Priority: P2)

The program lead, sponsors, and managers need a change management approach (stakeholder map, sponsor and manager roles, resistance and concerns, employee representative and works council engagement where required) and a communication plan with templates for launch, wave milestones, license review and reclamation notices, and adopted features.

**Why this priority**: Concerns about job impact, privacy, and quality limit adoption more than technology does; managers and sponsors shape behavior.

**Independent Test**: For one wave, a reader produces the stakeholder map, the communication calendar, and four messages (launch, 30-day notice with re-enablement offer, 60-day reclamation notice, new feature) from the templates.

**Acceptance Scenarios**:

1. **Given** a wave, **When** communications are planned, **Then** the guidance provides a calendar and templates with owner, audience, channel, and timing.
2. **Given** a license review in section 03, **When** users or managers are notified, **Then** notification templates exist for the reclamation steps defined in section 03 without restating its rules.
3. **Given** an adopted new feature from section 11, **When** it is announced, **Then** a template covers what changed, who gets it, how to use it, and known limits.
4. **Given** employee concerns (job impact, monitoring, quality), **When** they arise, **Then** the guidance gives a response approach and states where employee representative or works council consultation may be required, labeled as not legal advice.

---

### User Story 5 - Support users and close the feedback loop (Priority: P2)

Operations and support, champions, and the platform owner need a support model (self-help, champion, service desk, platform team), a knowledge base, feedback channels, and a triage path that routes feedback to enablement, governance, security incident response, or Microsoft.

**Why this priority**: Users drop off when early questions go unanswered; unrouted feedback hides quality and risk signals.

**Independent Test**: For five sample user issues (how-to, access, wrong answer, suspected data exposure, feature request), a reader names the support tier, owner, target response, and where the item goes next.

**Acceptance Scenarios**:

1. **Given** a user issue, **When** it is raised, **Then** the guidance states the support tier, owner, and response expectation.
2. **Given** a suspected data exposure or harmful output, **When** it is reported, **Then** the guidance routes it to section 05 incident response.
3. **Given** recurring feedback, **When** it is reviewed, **Then** the guidance states how it changes training, scenarios, or the backlog.

---

### User Story 6 - Measure and sustain adoption (Priority: P3)

The program lead, business owners, and the adoption team need an adoption measurement practice (usage, sentiment, and value signals with Microsoft sources and privacy constraints), reinforcement after launch, re-enablement before license reclamation, and continuous learning about new features, plus the evidence that adoption is ready to scale at each maturity stage.

**Why this priority**: Sustained use, not launch numbers, delivers value; it depends on the earlier stories being in place.

**Independent Test**: For a wave three months after launch, a reader lists the adoption signals with sources, the privacy rules for reporting, and the actions for low-usage groups (re-enable, then review licenses).

**Acceptance Scenarios**:

1. **Given** a wave after launch, **When** adoption is reviewed, **Then** the guidance names the usage, sentiment, and value signals and their Microsoft sources, and links KPI definitions to section 09.
2. **Given** a group or user with low usage, **When** it is reviewed, **Then** the guidance states the re-enablement offer made at the 30-day review and the notice sent before reclamation at 60 days under section 03 rules.
3. **Given** a maturity stage gate, **When** adoption readiness is assessed, **Then** the evidence is stated in the roadmap stage table and explained in section 07.

### Edge Cases

- Works council, employee representative, or privacy rules restrict usage analytics: the guidance must state the documented privacy controls (aggregation thresholds, minimum group sizes, role-based access) and the North Star default: group-level reporting with a minimum group size of at least 10 people, and per-user data only for the section 03 license review.
- A group is below the license or group-size thresholds of a Microsoft report: the guidance must state the threshold and an alternative signal.
- Users have Copilot Chat only, or Premium without Cowork access: enablement and messages must match the entitlement and avoid promising features they cannot use.
- Conditional Access does not yet cover all employees at the Controlled pilot stage: the light track waits until it does, at the latest the Production stage (section 10).
- A regulated business unit has optional data-handling settings turned off (section 05): training content must reflect the unit's settings.
- Usage stays low after enablement: the champion makes a re-enablement offer at the 30-day review; reclamation at 60 days follows the section 03 rules.
- The privacy assessment does not approve identifiable reports: the per-user steps are replaced by the group-level fallback in FR-018.
- Users fear job loss or monitoring: the guidance gives a response approach with sponsor and manager messages.
- A champion leaves or is inactive: detected in the champion review and replaced.
- Frontline, multilingual, or users with accessibility needs: formats and languages must be considered.
- Preview or Frontier features appear in demos or training: they are labeled with status and date and are not promised to all users; only the champion and platform team Frontier pilot audience uses them before adoption.
- Users adopt non-Microsoft AI tools (shadow AI): adoption messaging steers them to approved tools; detection and controls stay in section 05.
- A user shares a personal skill or plugin widely: adoption guidance points makers to publishing through the catalog (section 06).

## Requirements *(mandatory)*

### Functional Requirements

**Scope, structure, and conventions**

- **FR-001**: The guidance MUST deepen the existing section folder `docs/07-adoption-change` by adding pages inside it and linking them from the section page; changes to other sections are limited to the minimal additions required by FR-021 (measurement KPIs), FR-022 (roadmap stage evidence), FR-023 (appendix registers), FR-024 (resolved or re-pointed deferred entries), the in-product feedback row in the section 05 control baseline default settings table (FR-017), the report name concealment note and the group-level license-decision rule on the section 03 license lifecycle page (FR-018), the default pilot audience in the section 11 Pilot row (FR-019), links from existing pages, and minimal factual corrections recorded in the decision log, without restructuring them. Sections 08 to 11 otherwise remain placeholders.
- **FR-002**: The section overview page `docs/07-adoption-change/index.md` MAY be completely rewritten; the rewritten page MUST remain a stand-alone overview that follows the section-page contract, MUST route readers to every new page through a reading path that states the question each page answers, and MUST keep or re-point the existing deferred entries.
- **FR-003**: All diagrams in section 07 (currently D-07-01 generic and D-07-02 product-specific `adoption-enablers.drawio.svg`) MAY be redesigned or replaced. Product-specific diagrams MUST use the reference-architecture style of sections 03 to 06 (white canvas, titled boundary boxes, official icons with product names, numbered steps explained in a Steps list). Replaced or renumbered diagram ids MUST be updated everywhere they are referenced.
- **FR-004**: Every page in section 07 MUST carry both a generic and a product-specific diagram and follow the foundation conventions (summary, purpose and audience, key considerations, concise recommendations, security/governance/measurement implications, known limitations with status and verification date, deferred detail, related sections, Microsoft Learn references).
- **FR-005**: Additional official Microsoft icon sets MAY be obtained. Every set MUST come from an official Microsoft source, be recorded in the source register, be used unmodified, and never be committed; where no official icon exists, the existing fallback rule applies.
- **FR-006**: Pages SHOULD stay within about 400 to 900 words outside diagrams and references; the limit is aspirational. A page (including an edited page in another section) MAY exceed 900 words when the additional content adds significant value and records a one-sentence `length-justification`.

**Strategy and waves (US1)**

- **FR-007**: The guidance MUST define an adoption strategy outline (business outcomes, executive sponsorship, scope, success measures, risks) and the roles involved, consistent with the canonical roles and decision rights in section 04. It MUST state in one sentence how wave outcomes serve the organization's objectives and digital transformation strategy, linking the section 01 vision.
- **FR-008**: The guidance MUST define a wave plan (wave order, selection criteria for departments, outcome and baseline per wave, readiness criteria, duration) and a generic wave calendar template with example durations. North Star default, adjustable: a pilot wave of 6–8 weeks with 50–300 users; then waves of about 500–2,000 users, 8 weeks each (2 weeks prepare, launch, 4 weeks support, 2 weeks review), where the next wave may start after the previous launch; once at least two waves have closed (the pilot wave plus at least one standard wave) and the kit is stable (the last closed wave met the support targets and its review required no new template, training module, or support process), the remaining Microsoft 365 Copilot (Premium) and Cowork users are enabled in one organization-wide launch, the final wave, with the same communication kit and support period. A short worked example applies the defaults to a 300-user organization and shows how to adjust them when the organization is smaller than one standard wave. The guidance MUST state the conditions for the organization-wide launch and link them to the stage gates in section 10. Readiness criteria MUST link to their single homes (license and Cowork access in 03, oversharing wave closure in 05, stage gates in 10) rather than restating them. This resolves the deferred "calendar-based rollout plan" (10) at template level; plans for a specific organization stay out of scope.

**Personas, scenarios, and training (US2)**

- **FR-009**: The guidance MUST define a persona-based scenario approach: each persona maps to two or three scenarios per relevant host (Microsoft 365 Copilot, Copilot Chat, Cowork, approved agents) and to the entitlement defined in section 03, reusing the section 03 license personas and the section 06 maker personas instead of defining competing ones, with cross-industry examples. North Star default, adjustable: all employees with Copilot Chat (Basic) get a light track (self-paced basics, responsible use, community), open to all employees from the Controlled pilot stage (section 10) once the Identity and access controls of the section 05 security control baseline (MFA plus compliant device through Conditional Access) cover all employees who can reach Copilot Chat, otherwise from the Production stage, when section 10 requires Conditional Access for all users; independent of waves; the full wave program (champions, scenarios, wave support) covers Microsoft 365 Copilot (Premium) and Cowork users; Copilot Chat demand signals feed license planning in section 03. This resolves the deferred "role-specific use-case libraries per persona" (07) and the "industry-specific persona catalogs" (03) at cross-industry level.
- **FR-010**: The guidance MUST define a role-based training curriculum for end users (by entitlement), managers, champions, makers, and administrators, with formats (self-paced, live, in-the-flow, community), Microsoft learning resources with status, and teaching of the acceptable use guidance owned by section 05 (Cowork approvals, AI-generated content disclosure); section 07 owns the training and section 05 the guidance content. The maker track MUST link section 06 maker personas and templates. North Star default, adjustable: Copilot Academy stays available to all users (Microsoft's default) because the light track depends on it; restricting it to Copilot-licensed users needs a documented reason and replacement light-track content (for example Microsoft's Copilot help and learning page). This resolves the deferred "role-specific training curricula" (07) and the "maker training curriculum" (06).
- **FR-011**: The guidance MUST cover Cowork-specific enablement: delegating multi-step work, reviewing and approving actions, credit awareness, and when not to use Cowork, consistent with section 05 acceptable use and section 03 credit guidance. North Star default, adjustable: Cowork access (the spending policy group in section 03) is granted only after the user completes a short (about 30 minutes) Cowork and responsible-use module; Microsoft 365 Copilot (Premium) users receive onboarding within their first two weeks, tracked but not gated.

**Champions and community (US3)**

- **FR-012**: The guidance MUST define a champion program (selection criteria, target ratio, protected time, responsibilities, cadence, recognition and incentives, renewal) labeled as North Star defaults where not from Microsoft (ratio and time, North Star default, adjustable: about one champion per 50 users, at least one per team or site; 2 hours a week during a wave's first 3 months, then 2 hours a month; recognition is non-monetary: the champion role in performance goals, a certificate or badge, early feature access through the Frontier subset, and sponsor recognition each quarter), consistent with the adoption champion role in section 04. This resolves the "champion program operating details and incentives" follow-up topic and the "community operating model" part of the deferred maker entry (06).
- **FR-013**: The guidance MUST describe the community channels (the Microsoft Copilot adoption community in Viva Engage, a champion forum, the maker community from section 06), their owners and moderation, and how champion activity is reviewed.

**Communication and change (US4)**

- **FR-014**: The guidance MUST define a change management approach: stakeholder map, sponsor and manager roles, handling of concerns (job impact, monitoring, quality, trust), and when employee representative or works council consultation may be required, labeled as examples and not legal advice. North Star default, adjustable: a manager briefing (about 45 minutes: the wave outcome, modeling use, responding to job and monitoring concerns, the group-level reporting stance) before launch is a wave readiness criterion, with at least 80% of the wave's people managers briefed. North Star default, adjustable: program progress is reported to stakeholders in a fixed rhythm: a monthly one-page adoption report from the program lead to the executive sponsor and business owners (wave status, ADO and VAL KPIs from section 09, risks, decisions needed), a quarterly summary to the AI council at one of its monthly meetings (section 04 AI council forum; the program lead presents as its secretary), and a wave-close summary after each wave review.
- **FR-015**: The guidance MUST provide a communication plan per wave (calendar with owner, audience, channel, timing) and message templates for: wave launch, readiness and invitation, weekly tips, license review and reclamation notices to users and managers (following the steps in section 03), and adopted-feature announcements (following section 11). North Star default, adjustable: the program lead holds the Organizational Messages Writer role, the platform owner holds the Organizational Messages Approver role, and the cost owner stays accountable for the 30-day and 60-day notice content under section 03 and signs off those templates. This resolves the deferred "user and manager notification templates for review and reclamation" (03) and "communication templates for adopted features" (11).

**Support and feedback (US5)**

- **FR-016**: The guidance MUST define a support model (self-help, champion, service desk, platform team) with owners, response expectations, and the knowledge base content the service desk needs. North Star default, adjustable: how-to questions answered within 1 business day; access or license issues resolved within 2 business days; quality issues (wrong or poor answers) triaged within 5 business days into the backlog review; suspected data exposure or harmful output routed immediately to section 05 incident response, whose targets apply.
- **FR-017**: The guidance MUST define feedback channels (in-product feedback, surveys, community, champions) and a triage path that routes each item to enablement, the governance backlog (04), incident response (05), the extension backlog (06), or Microsoft, with the documented behavior of in-product feedback and its admin controls stated with status. North Star default, adjustable: in-product feedback to Microsoft and in-product surveys stay on; content samples (prompts, responses, logs) and screenshots and attachments are off by default; Microsoft follow-up on submitted feedback is off, because it gives Microsoft a direct contact path to users outside the support model; feedback portal access stays at Microsoft's default; internal channels (champions, surveys, service desk) capture detail; a regulated business unit may turn feedback and surveys off with a documented reason. These defaults live as one row in the section 05 control baseline default settings table, the single home of data-handling settings; section 07 explains the feedback loop and links to that row.

**Measure and sustain (US6)**

- **FR-018**: The guidance MUST define adoption signals (usage, sentiment, value) with their Microsoft sources (for example the Copilot Dashboard, Microsoft 365 admin center Copilot reports, Cowork and agent usage reports, Viva Pulse), owners, and cadence, linking KPI definitions to section 09, and MUST state documented privacy controls and license or group-size thresholds with status. North Star default, adjustable: adoption reporting to managers and business owners is at group level only, with a minimum group size of Microsoft's report threshold or at least 10 people, whichever is higher; per-user last-activity data is used only for the license review in section 03 by the cost owner and platform owner. Report name concealment in the Microsoft 365 admin center stays on unless the organization's privacy assessment (and works council consultation where required) approves identifiable reports for the section 03 license review; if approved, roles with user details go only to the cost owner and platform owner, and other report viewers get the role without user details. If identifiable reports are not approved, users still get the 30-day organizational message (FR-019), the champion's re-enablement offer becomes an open session for low-usage groups, no manager notice is sent, and license decisions follow the group-level rule on the section 03 license lifecycle page instead of per-user reclamation.
- **FR-019**: The guidance MUST define reinforcement after launch (refresher content, new scenarios, recognition), re-enablement steps for low-usage groups and users before license reclamation (North Star default, adjustable: at the section 03 30-day inactivity review, users get a custom organizational message with the champion's re-enablement offer (a 15-minute session or two role scenarios), which Microsoft targets at inactive Copilot users without showing names; users the message cannot reach are covered by open champion sessions; when identifiable reports are approved, the manager also gets an email notice and the champion contacts the user; at 60 days the reclamation notice follows the section 03 rules, which stay the single home of the decision; when identifiable reports are not approved, the FR-018 fallback applies), and continuous learning about new features linked to section 11. North Star default, adjustable: a named subset of champions (about 10%) plus the platform team forms the Frontier pilot audience and is the default named audience of the section 11 Pilot step, which links to section 07 as the subset's single home; they test features against the evaluation record and prepare scenarios and messages for adopted features; all other users stay on Standard release.
- **FR-020**: The guidance MUST explain how Microsoft Agent 365 and Microsoft Purview support adoption: promoting approved agents from the catalog (06) and agent usage signals, and responsible use signals and protections users need to understand (05), without restating their configuration.

**Cross-section integration**

- **FR-021**: Adoption KPIs MUST be defined in, or linked to, the measurement section's KPI table, preferring extensions of the existing ADO-L, ADO-O, VAL-L, and VAL-O definitions over new KPI ids.
- **FR-022**: The roadmap section's stage table MUST stay the single home of gate criteria; each stage's exit criteria MUST gain a short "Adoption evidence:" clause (about 3–12 words), and the adoption guidance MUST explain how to produce each item and link to the roadmap rather than restating gate criteria.
- **FR-023**: The guidance MUST update the appendix registers (glossary, source register, diagram index, decision log, traceability, revalidation checklist) and record divergences from earlier statements in the decision log.
- **FR-024**: The guidance MUST resolve the deferred entries pointing to section 07 that fall within its scope (FR-008, FR-009, FR-010, FR-012, FR-015) and update the pointing entries in sections 03, 06, 07, 10, and 11 and the follow-up topics in the contributing guide. "KPI definitions, baselines, and value reporting for adoption" stays deferred to 09 except for the KPI extensions in FR-021. No deferred entry may be orphaned.

**Verification and confidentiality**

- **FR-025**: All product and licensing claims MUST be verified against official Microsoft sources (Microsoft Learn and Microsoft's official adoption resources), cited in the source register, and labeled with status and verification date where preview, limited, or changing. Copilot Studio MUST NOT be used as a design basis, and no customer-specific information, tenant identifiers, personal data, or secrets MUST be included. Third-party change management frameworks MAY be named only as optional examples.

### Key Entities *(include if feature involves data)*

- **Adoption strategy**: business outcomes with baseline and business owner, executive sponsor, scope (light track; full wave program), success measures (section 09 KPI ids), risks.
- **Adoption wave**: type (pilot, standard, or organization-wide launch), department or group, business outcome and baseline, sponsor, business owner, readiness criteria, start and end, status.
- **Persona (adoption view)**: persona from section 03 or 06, entitlement, scenarios per host, training path, champion coverage.
- **Scenario**: name, persona, host, outcome, sample prompt or task, prerequisites (entitlement, data, approved agent), status.
- **Training module**: audience, entitlement, format, duration, gate, source (Microsoft or organization), content rule, status.
- **Champion**: business unit, team, time allocation, responsibilities, Frontier subset membership, activity status, renewal date.
- **Communication item**: wave, audience, owner, channel, timing, template.
- **Progress report**: report, audience, cadence, content, owner, forum.
- **Support and feedback item**: type, tier, owner, response expectation, destination; in-product feedback defaults live in the section 05 settings table.
- **Adoption signal**: signal, source, owner, cadence, privacy constraint, threshold.
- **Re-enablement**: 30-day notice to user and manager with the champion's offer; 60-day reclamation notice under section 03 rules.
- **Adoption evidence**: evidence item, producing activity, stage gate (section 10).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A reader produces a wave plan for an organization with five business units (order, outcomes, sponsors, readiness checks, calendar) in under 30 minutes using only the strategy and wave guidance.
- **SC-002**: For each of five sample personas, a reader finds the entitlement, at least two scenarios, and the training path within 2 minutes per persona, with all 15 lookups matching the intended answer.
- **SC-003**: For a 2,000-person business unit, a reader designs the champion network (count, selection, time, cadence, recognition) and community channels in under 20 minutes.
- **SC-004**: For one wave, a reader produces the communication calendar and four messages (launch, 30-day notice with re-enablement offer, 60-day reclamation notice, new feature) from the templates in under 30 minutes.
- **SC-005**: For five sample user issues, a reader names the support tier, owner, response expectation, and destination for all five.
- **SC-006**: For a wave three months after launch, a reader lists at least four adoption signals with their sources, the privacy rules for reporting, and the actions for a low-usage group.
- **SC-007**: 100% of product and licensing claims in section 07 cite an official source with a verification date; 0 unlabeled preview or changing claims remain.
- **SC-008**: 100% of pages in section 07 meet the foundation conventions, carry both diagram tiers in the reference style, pass the documentation validator with 0 failures, and either stay within 900 words or record a justification.
- **SC-009**: A first-time reader finds the right adoption page for five sample questions (for example "how do we plan rollout waves?", "what training does a Cowork user need?", "how many champions do we need?", "how do we tell users their license is being reviewed?", "how do we measure adoption?") from the section overview in under 5 minutes.
- **SC-010**: The deferred entries in scope are resolved, out-of-scope entries are re-pointed where needed, and no deferred entry pointing to section 07 is orphaned.
- **SC-011**: Every maturity stage in the roadmap stage table has an "Adoption evidence:" clause, and the adoption guidance explains how to produce each item without restating gate criteria.

## Assumptions

- Commercial cloud is assumed; government and sovereign cloud differences are labeled as caveats.
- The existing folder name `07-adoption-change` is kept; the user's `07-adoption-and-change-management` refers to the same section.
- Section 03 remains the single home for license personas, entitlements, and license review and reclamation rules; section 04 for roles, decision rights, and business-unit governance; section 05 for acceptable use, responsible AI, data-handling settings, and incident response; section 06 for maker personas, templates, and the extension catalog; section 09 for KPI definitions; section 10 for stage gates; section 11 for feature evaluation. Section 07 links to them and adds the adoption practice.
- Microsoft's official adoption resources (for example the Microsoft Copilot adoption site and its kits) may be cited as official sources alongside Microsoft Learn; their content is verified on the retrieval date like other sources.
- Viva Insights, Viva Engage, Viva Pulse, and Viva Learning are covered where they support adoption; their licensing is stated with status and linked to section 03.
- North Star defaults (for example champion ratio, protected time, support response targets, wave durations) are labeled "North Star default, adjustable" and are not Microsoft guidance.
- Employee representative, works council, and privacy content is examples only and not legal advice.
- The existing validator, reference diagram helper, icon sets, and appendix registers from features 001 to 005 are reused.
- The researcher's draft in `docs/reference/` may be used as input only; official sources win where they differ.
