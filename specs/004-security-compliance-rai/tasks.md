# Tasks: Security, Compliance, and Responsible AI

**Input**: Design documents from `/specs/004-security-compliance-rai/`

**Prerequisites**: [plan.md](./plan.md), [spec.md](./spec.md), [research.md](./research.md), [data-model.md](./data-model.md), [contracts/](./contracts/), [quickstart.md](./quickstart.md)

**Tests**: No test-first tasks were requested. Quality is enforced by `tools/validate-docs.ps1` and the reader tests in [quickstart.md](./quickstart.md).

**Organization**: Tasks are grouped by user story. All commits and the PR title use Conventional Commits (`type(scope): description`).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependency on an incomplete task)
- **[Story]**: User story the task belongs to (US1–US6)

## Authoring rules that apply to every content task

- **Page contract.** Pages in `docs/05-security-compliance-responsible-ai/` follow [contracts/security-page.md](./contracts/security-page.md):
  - front matter with `section: 05-security-compliance-responsible-ai`, `status: foundation`, `audience` from the glossary roles, `last-reviewed` set to the authoring date, and `diagram-style: reference`;
  - the ten required headings in order;
  - Summary of at most 150 words;
  - 3–7 concise recommendations;
  - at least one `Deferred: <topic> (deepen in <section or page>)` entry;
  - a link back to `./index.md` in Related sections;
  - Microsoft Learn references with `[S-nnn]` ids.
- **Length.** About 400–900 words outside Diagrams and References; the limit is aspirational. A page (including an edited page in another section) may exceed 900 words only with a one-sentence `length-justification` in its front matter stating the added value (FR-006).
- **Diagrams.** Each page has one generic Mermaid diagram and one product-specific `.drawio.svg` in reference style per `specs/002-licensing-cost-management/contracts/reference-diagram.md` (white canvas, titled boundary boxes, official icons with the product name beneath, numbered markers, a `**Steps**:` list that matches the markers), plus Legend, Caption, Description, and Sources. The **Legend lists only the icon sets and icon gaps that diagram actually shows**. Generate diagrams with the session-local helper `gen_reference.py` (kept outside the repository), render a PNG, and review it visually before use. Diagram ids follow reading order: index D-05-01/02, control baseline 03/04, identity 05/06, agent security 07/08, data protection 09/10, oversharing 11/12, threat protection 13/14, incident response 15/16, compliance 17/18, responsible AI 19/20.
- **Tables.** Use the formats in [contracts/security-artifacts.md](./contracts/security-artifacts.md).
- **License labeling.** The baseline is Microsoft 365 E5 plus Microsoft 365 Copilot (Premium). Every control that needs E5 or an extra license (Microsoft Agent 365, Microsoft Entra ID Governance, Microsoft Sentinel) is labeled and paired with an E3 fallback or manual compensating control (research R2). Licensing detail links to `../03-licensing-and-cost/` pages, not restated.
- **North Star defaults.** Label them "North Star default, adjustable":
  - incident targets: Critical triage 1 hour and containment 4 hours; High triage 4 hours and containment 24 hours; Medium and Low triage 1 business day, handled in the weekly operations review; root cause review within 10 business days for Critical and High;
  - device access: multifactor authentication plus a managed or compliant device for both Microsoft 365 Copilot and Copilot Cowork, no unmanaged access;
  - Cowork action approvals: no tiered pre-authorization rule (no admin control enforces one). State the documented behavior (Cowork asks for explicit approval before sensitive actions; "Don't ask again" applies only to the current conversation) and protect High-tier scenarios with enforceable controls: DLP, access scoped through the spending policy and audience, blocking plugins and MCP tools, and audit review;
  - data-handling settings: web search grounding, Anthropic models, and Cowork browsing on with documented controls; turning one off needs a specific documented reason (regulatory, contractual, data residency obligation, or verified risk) approved by the AI council, not preference. State Microsoft's own default where it differs (Cowork browsing off by default; Anthropic off by default in EU, EFTA, and UK);
  - oversharing wave closure: all high-risk findings for in-scope sites fixed or under a temporary control recorded as an exception of at most 90 days; medium and low findings have an owner and due date; site owner access reviews complete;
  - labeling baseline: default label for new documents and email, auto-labeling of sensitive information types (E5), encryption on the highest labels, mandatory labeling only for regulated business units;
  - responsible AI assessment: Low 5-question maker self-check; Medium short form reviewed by the platform owner; High full assessment independently reviewed by the security and compliance reviewer before the AI council decides.
- **Risk tiers.** Use Low, Medium, High, and Prohibited by name and link `../04-governance-operating-model/risk-tiers.md`; never restate criteria or approvers. Decision rights, forums, and exceptions link to section 04.
- **Verification.** Verify every product claim on Microsoft Learn on the authoring date, using the facts in [research.md](./research.md). Cite with `[S-nnn]`; label preview, rolling-out, or limited items with status and date; where Learn is silent write "not documented by Microsoft (verified <date>)". Use Learn terms ("prompt injection", "jailbreak"; current "Data Security Posture Management", with "DSPM for AI (classic)" only when referring to the legacy version). Commercial cloud is assumed.
- **Regulatory content.** Named frameworks (EU AI Act, GDPR, ISO/IEC 42001, NIST AI Risk Management Framework) are examples only and labeled "not legal advice".
- **Icons.** Official icons only: Microsoft Entra (S-003; Entra ID, Entra ID Governance), Azure (S-005; Conditional Access, Entra ID Protection, Intune, Microsoft Sentinel, Key Vault), Microsoft 365 generic glyphs (S-002), Power Platform (S-073; Microsoft Agent 365 icon only, never Copilot Studio). Microsoft Purview, Microsoft Defender XDR, Defender for Cloud Apps, Defender for Office 365, Microsoft 365 Copilot, Copilot Cowork, and the Microsoft 365 admin center have no official icon: use a generic glyph or labeled neutral shape and say so in the Legend. Never use the Microsoft Defender for Cloud icon for Defender XDR or the Azure Information Protection icon for Purview.
- **Scope and confidentiality.** Copilot Studio appears only as a scope statement. No customer, tenant, or non-public information; no legal advice (FR-024).
- **Links.** Link only to pages that already exist when the task runs, except sibling pages in section 05 listed in the plan (all exist before validation).
- **Shared files.** `docs/12-appendix/*.md`, `docs/03-…/*.md`, `docs/04-…/*.md`, `docs/08-…/index.md`, `docs/09-…/index.md`, `docs/10-…/index.md`, `docs/contributing.md`, and `docs/README.md` are edited by one task at a time; tasks touching them are not `[P]`.
- **Sources.** New source rows are added by the register task of the story whose pages first cite them (titles and URLs in the New sources table of [research.md](./research.md)), so no source is ever uncited. Add `05` to the `Used in` column of reused sources when first cited.

---

## Phase 1: Setup

- [X] T001 Confirm the branch is `004-security-compliance-rai`, that `git check-ignore -v docs/assets/icons/azure` reports the icons as ignored, that the icons named in the authoring rules exist locally (for example `Conditional-Access`, `Entra-ID-Protection`, `Intune`, `Azure-Sentinel` in `docs/assets/icons/azure`, and `Microsoft Entra ID Governance color icon` in `docs/assets/icons/entra`), and that the session-local helper `gen_reference.py` runs on a sample spec
- [X] T002 Commit the spec artifacts in `specs/004-security-compliance-rai/` with `docs(spec): add security, compliance, and responsible AI spec, plan, and tasks`

---

## Phase 2: Foundational (Blocking Prerequisites)

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [X] T003 Update `docs/12-appendix/glossary.md` (terms only, no new roles):
  - `Security control baseline` (North Star set of controls by layer with enforcing capability, owner, minimum risk tier, stage, license, status);
  - `Compensating control` (control that covers a documented product gap or an unlicensed capability);
  - `AI incident` (security or responsible AI event involving Copilot, Cowork, an agent, or an extension; severities Critical, High, Medium, Low);
  - `Prompt injection` and `Jailbreak` (Learn terms; prompt injection can be direct or hidden in content and web pages), cited [S-117];
  - `Shadow AI` (use of non-Microsoft AI apps not approved by the organization);
  - `Responsible AI impact assessment` (assessment scaled by risk tier);
  - `Microsoft Entra Agent ID` (identity framework for AI agents), cited [S-116];
  - `Data Security Posture Management (DSPM)` (current Purview solution; "DSPM for AI (classic)" and "DSPM (classic)" are legacy versions), cited [S-112].
- [X] T004 Add source rows S-102, S-112, S-113, S-116, S-117, S-119, and S-236 (cited by the glossary from T003, by the decision records from T005, or by the overview mapping in T037) to `docs/12-appendix/source-register.md`, verified on the retrieval date, with page date and a short note. S-102, S-112, S-113, S-116, S-117, S-119 go in the section 05 id block; S-236 goes after S-224 in an overflow block. Other new sources are added by each story's register task.
- [X] T005 Add decision records to `docs/12-appendix/decision-log.md` (next sequential ids from DR-057), citing only sources already in the register:
  - **E5 baseline with E3 fallbacks** for the security control baseline (Copilot controls Foundational versus Optimized split; DLP for Copilot, Audit Premium, Communication Compliance, Insider Risk Management, DSPM are E5) [S-236];
  - **North Star security defaults**: incident targets, device access, oversharing wave closure, labeling baseline, responsible AI assessment depth; and **Cowork action approvals**: the tiered pre-authorization rule from clarification is dropped because no admin control enforces it and "Don't ask again" applies only to the current conversation; High-tier scenarios rely on enforceable controls [S-119];
  - **Data-handling settings on by default**: web search grounding, Anthropic models, and Cowork browsing on with controls; turn-off needs a documented reason approved by the AI council; Microsoft's defaults differ (Cowork browsing off; Anthropic off in EU, EFTA, UK; Anthropic excluded from the EU Data Boundary until it joins starting December 2026; DPA and EU Data Boundary do not apply to web search queries) [S-006], [S-105];
  - **Conditional Access targeting**: Microsoft's Copilot-specific Conditional Access page was removed; policies target the Office 365 app group, which contains the Copilot platform apps; targeting Cowork separately is not documented [S-113], [S-108];
  - **DSPM custom data risk assessments are not preview** (corrects section 04 "custom assessments in preview") [S-106], [S-112]; and **wave closure aligned**: section 04 now blocks a wave only on open high-risk findings without an exception, matching the closure criterion in section 05;
  - **Source id overflow**: section 05 uses S-102 and S-111 to S-120, then continues at S-225;
  - **Security content placement in placeholder sections**: SEC-L and SEC-O extended in 09, "Security evidence:" per stage in 10, deferred entries re-pointed in 03, 04, and 08.
- [X] T006 Run `pwsh -File tools/validate-docs.ps1` and confirm 0 failures before story work

**Checkpoint**: Glossary, first sources, and decisions ready

---

## Phase 3: User Story 1 - Establish the security control baseline (Priority: P1) 🎯 MVP

**Goal**: A reviewer can build the pilot readiness baseline and knows the extra controls per tier.

**Independent Test**: Produce a pilot readiness baseline for a sample tenant and list the extra controls a High-tier Cowork scenario needs (spec US1, SC-001, SC-002).

- [ ] T007 [P] [US1] Create `docs/05-security-compliance-responsible-ai/control-baseline.md`. It covers:
  - the control baseline table "Layer | Control | Enforcing capability | Owner | Min tier | Stage | License (E3 fallback) | Status" with at least two controls in each layer (identity and access; devices and endpoints; data protection; apps, agents, and extensions; threat protection; compliance and audit), including every control used in quickstart SC-002; each row names exactly one owner role; controls with "Min tier" Low form the pilot readiness baseline (FR-007);
  - the tier control set table "Tier | Additional controls | Additional security evidence" for Medium and High (cumulative), linking `../04-governance-operating-model/risk-tiers.md` instead of restating criteria (FR-008);
  - the default settings table "Setting | North Star default, adjustable | Who may change it, and when" with the six rows from the data model (web search grounding, Anthropic models, Cowork browsing, device access, Cowork action approvals, sensitivity labeling), stating Microsoft's own default where it differs [S-006], [S-230], [S-231];
  - the regulated business unit pattern: Entra security group scope, a dedicated spending policy as the Cowork access grant, lower limits, mandatory labeling, model and web settings on unless a documented reason is approved by the AI council, approvals; cost mechanics link to `../03-licensing-and-cost/spending-policy-patterns.md` (FR-022);
  - generic diagram `D-05-03` (layered baseline from identity to compliance with tier add-ons).
- [ ] T008 [US1] Create `docs/05-security-compliance-responsible-ai/diagrams/control-baseline.drawio.svg` and embed it in `control-baseline.md` with Steps, Legend, Caption, Description, and Sources (depends on T007). It is `D-05-04`:
  - **Boundaries**: Microsoft Entra (Conditional Access, Entra ID Protection, Entra ID); devices (Intune); data protection (Microsoft Purview as a labeled shape: labels, DLP, audit); Microsoft 365 admin center (Copilot settings, Agents > Tools, Microsoft Agent 365 registry, Cost management); threat protection (Microsoft Defender XDR as a labeled shape).
  - **Numbered steps**: user sign-in checked, device compliance, data protected, agents and extensions governed, threats detected, interactions audited.
- [ ] T009 [US1] In `docs/03-licensing-and-cost/spending-policy-patterns.md`, replace the deferred entry "policy templates for regulated business units" with a pointer to `../05-security-compliance-responsible-ai/control-baseline.md`, keeping at least one Deferred entry and the page within its current length state. Then update `docs/12-appendix/diagram-index.md` (`D-05-03`, `D-05-04`) and `docs/12-appendix/source-register.md` (add rows for new ids cited by the page, for example S-230, S-231; `Used in`) (depends on T007, T008)
- [ ] T010 [US1] Run `pwsh -File tools/validate-docs.ps1`, fix failures in US1 files, and run SC-001 and SC-002 from `specs/004-security-compliance-rai/quickstart.md`

**Checkpoint**: US1 complete and independently reviewable (MVP)

---

## Phase 4: User Story 2 - Protect data and remediate oversharing before each rollout wave (Priority: P1)

**Goal**: Reviewers and site owners can protect content and close each wave with evidence.

**Independent Test**: For a sample wave, list the assessment, remediation by owner, protection controls, temporary controls, and Cowork gaps with compensating controls (spec US2, SC-004, SC-012).

- [ ] T011 [P] [US2] Create `docs/05-security-compliance-responsible-ai/data-protection.md`. It covers:
  - sensitivity labels and encryption: Copilot needs both VIEW and EXTRACT; with VIEW only it can link without summarizing; S/MIME and password-protected file limits [S-111], [S-044];
  - the labeling baseline (North Star default, adjustable) with E3 fallback (FR-011);
  - label inheritance: Copilot (highest priority wins) versus Cowork (new Word, Excel, PowerPoint, Outlook, PDF content; user-defined permission labels not supported yet; no label above 50 MB or when unavailable to the user); behavior for user-defined permissions in Copilot "not documented by Microsoft (verified <date>)" [S-044], [S-100];
  - DLP for the location "Microsoft Copilot, Copilot Chat, and Copilot Cowork" as a table with status and Cowork coverage: block web search for sensitive prompts (available); block processing of prompts with sensitive information types (preview, rolling out); block labeled files and emails (available); block external email (preview; not supported for Cowork); limits (no scan of files uploaded into prompts; up to 4 hours to apply; simulation mode). DLP for Copilot is E5; E3 fallback: encryption without EXTRACT for the most sensitive content plus restricted content discovery [S-101], [S-236];
  - the compensating controls table "Gap | Status (date) | Compensating control | Owner" listing every documented Cowork gap: data classification not supported; Compliance Manager not supported; not in the Apps and agents dashboard or AI observability page; user-defined permission labels not inherited; no label above 50 MB; DLP external email blocking not supported for Cowork (FR-012, SC-004) [S-100], [S-101];
  - a short "Non-Microsoft AI apps (shadow AI)" subsection: discover with Defender for Cloud Apps "Generative AI" category and Purview DSPM (E5), limit sensitive data with Endpoint DLP and inline DLP in Microsoft Edge for Business for Intune-managed Windows devices, and steer users to Microsoft 365 Copilot; licensing and status labeled; a full shadow AI program is out of scope (FR-012a) [S-120], [S-233], [S-118];
  - generic diagram `D-05-09` (protection decision: label, DLP, response).
- [ ] T012 [US2] Create `docs/05-security-compliance-responsible-ai/diagrams/data-protection.drawio.svg` and embed it in `data-protection.md` (depends on T011). It is `D-05-10`:
  - **Boundaries**: users and devices (Intune, Microsoft Edge); Microsoft 365 Copilot and Copilot Cowork (generic glyphs); Microsoft Purview (labeled shape: sensitivity labels, DLP, DSPM); Microsoft 365 content (SharePoint, OneDrive, Exchange as generic glyphs); non-Microsoft AI apps (neutral shape).
  - **Numbered steps**: prompt checked by DLP, grounding limited by labels and usage rights, Cowork-created content inherits labels, sensitive data to unapproved AI apps blocked in Edge.
- [ ] T013 [P] [US2] Create `docs/05-security-compliance-responsible-ai/oversharing-remediation.md`. It covers:
  - the wave process table "Step | Activity | Capability | Owner | Output": scope; assess with the default DSPM data risk assessment (weekly, top 100 sites by usage, first results after about 4 days) and custom assessments (results after about 48 hours, expire after 30 days); SharePoint Advanced Management data access governance reports and "Everyone except external users" insights; site owner access review; fix (permissions, labels, inactive sites, site ownership); temporary control (restricted content discovery or restricted access control) recorded as an exception of at most 90 days; record [S-106], [S-112], [S-092];
  - SharePoint Advanced Management features are included once at least one Microsoft Copilot license is assigned; restricted site creation is not included [S-092];
  - ownership consistent with section 04: security and compliance reviewer accountable, site owners responsible (link `../04-governance-operating-model/data-governance-oversight.md`);
  - the closure criterion verbatim as a list (North Star default, adjustable) (FR-010);
  - one worked wave example with sample findings (no real data) that applies the criterion and reaches a decision (SC-012);
  - Microsoft's "Secure & Governed Data Foundation for Microsoft Copilot" blueprint as the reference [S-096];
  - generic diagram `D-05-11` (wave states: scoped, assessed, remediating, closed or blocked).
- [ ] T014 [US2] Create `docs/05-security-compliance-responsible-ai/diagrams/oversharing-remediation.drawio.svg` and embed it in `oversharing-remediation.md` (depends on T013). It is `D-05-12`:
  - **Boundaries**: Microsoft Purview (labeled shape: DSPM data risk assessment); SharePoint Advanced Management (generic glyph: data access governance reports, site access review, restricted content discovery); site owners; governance records (exception register, wave decision record).
  - **Numbered steps**: assess, report, site owner review, fix or temporary control, record exception, close wave.
- [ ] T015 [US2] In `docs/04-governance-operating-model/data-governance-oversight.md`, correct "custom assessments in preview" to match Learn (custom assessments are not labeled preview), reword the Timing line to "open high-risk findings block the wave or need an exception; see the closure criterion in [Oversharing remediation](../05-security-compliance-responsible-ai/oversharing-remediation.md)" so both sections state one rule, and replace the deferred entry "wave remediation runbook for site owners" with a pointer to `../05-security-compliance-responsible-ai/oversharing-remediation.md`; keep at least one Deferred entry on that page. Then update `docs/12-appendix/diagram-index.md` (`D-05-09` to `D-05-12`) and `docs/12-appendix/source-register.md` (add rows S-111, S-118, S-120, S-233 and any other new id cited; `Used in`) (depends on T011–T014)
- [ ] T016 [US2] Run `pwsh -File tools/validate-docs.ps1`, fix failures, and run SC-004 and SC-012 from `quickstart.md`

**Checkpoint**: US1 and US2 work independently

---

## Phase 5: User Story 3 - Secure identity, access, and agents (Priority: P2)

**Goal**: Platform owners configure access, roles, consent, and extension security checks per tier.

**Independent Test**: Define the Conditional Access approach, least-privilege role assignments, the consent setting, and the access requirements for a plugin with a remote MCP server (spec US3).

- [ ] T017 [P] [US3] Create `docs/05-security-compliance-responsible-ai/identity-and-access.md`. It covers:
  - the Conditional Access default (North Star default, adjustable): multifactor authentication plus a managed or compliant device for both Microsoft 365 Copilot and Copilot Cowork, no unmanaged access; target the Office 365 app group, which contains "Enterprise Copilot Platform" and "Copilot Data Platform" (list subject to change); a Cowork-specific target is not documented by Microsoft (verified <date>); roll out in report-only mode and policy impact first [S-113], [S-114], [S-108];
  - Cowork browser tasks run in Microsoft Edge on the user's device and inherit Conditional Access, DLP, and tenant browsing policies; Edge allow, block, and view-only lists apply [S-006], [S-115];
  - the unmanaged or personal device case: denied by default; exceptions follow `../04-governance-operating-model/approvals-and-exceptions.md`;
  - user consent: allow only for apps from verified publishers for low-impact permissions, plus the admin consent workflow [S-109];
  - least-privilege administrative roles table "Task | Least-privileged role | Needs a more privileged role when" for Copilot settings, AI providers (Anthropic), agents, plugins and MCP servers, spending policies, Conditional Access, Purview policies; AI Administrator cannot configure Conditional Access or access package policies [S-095], [S-089], [S-086], [S-231]; verify each role on Learn and label any unverified mapping;
  - generic diagram `D-05-05` (sign-in decision: identity, device, session).
- [ ] T018 [US3] Create `docs/05-security-compliance-responsible-ai/diagrams/identity-and-access.drawio.svg` and embed it in `identity-and-access.md` (depends on T017). It is `D-05-06`:
  - **Boundaries**: users and devices (Intune, Microsoft Edge); Microsoft Entra (Conditional Access, Entra ID Protection, Entra ID); Microsoft 365 (Microsoft 365 Copilot, Copilot Cowork as generic glyphs); administrators (AI Administrator, Conditional Access Administrator as role glyphs).
  - **Numbered steps**: sign-in, risk and device evaluation, access granted to Copilot and Cowork, Cowork browser task under the same policies, administrators assigned least-privileged roles.
- [ ] T019 [P] [US3] Create `docs/05-security-compliance-responsible-ai/agent-and-extension-security.md`. It covers:
  - the security checks per tier table "Check | Low | Medium | High" for authentication method, permissions and scopes, data flows inside versus leaving the Microsoft 365 service boundary (external services fall under their own terms and need vendor review), publisher, secrets handling, logging, linking `../04-governance-operating-model/risk-tiers.md` (FR-014);
  - plugin, MCP server, and MCP tool controls: block or scope to all users, no users, or specific users and groups; a single skill inside a plugin package cannot be blocked [S-084];
  - custom skills in Cowork are not validated by Microsoft [S-119];
  - Microsoft Entra Agent ID: available to all Entra customers; agent identities are service principals with sponsors; lifecycle policies, agent risk in Conditional Access, and overprivileged-agent detection are preview; extending Entra security features to agents requires Microsoft Agent 365; agent-specific access reviews are not documented by Microsoft (verified <date>) [S-116], [S-093];
  - deferred: threat models and red-team scenarios for extensions (deepen in 06-extensibility);
  - generic diagram `D-05-07` (extension review by tier).
- [ ] T020 [US3] Create `docs/05-security-compliance-responsible-ai/diagrams/agent-and-extension-security.drawio.svg` and embed it in `agent-and-extension-security.md` (depends on T019). It is `D-05-08`:
  - **Boundaries**: makers; Microsoft 365 admin center (Agents > Tools for plugins, skills, MCP servers; Microsoft Agent 365 registry with its official icon); Microsoft Entra (Entra ID for agent identities); external services (neutral shape, outside the Microsoft 365 service boundary).
  - **Numbered steps**: submit extension, security checks by tier, agent identity and sponsor, publish to scoped audience, MCP calls leave the boundary under vendor terms, block on finding.
- [ ] T021 [US3] In `docs/08-integration-workflows/index.md`, re-point the deferred entry "Network, proxy, and identity configuration runbooks" to 08-integration-workflows (FR-022). Then update `docs/12-appendix/diagram-index.md` (`D-05-05` to `D-05-08`) and `docs/12-appendix/source-register.md` (add S-114, S-115 and any other new id cited; `Used in`) (depends on T017–T020)
- [ ] T022 [US3] Run `pwsh -File tools/validate-docs.ps1`, fix failures, and confirm the US3 independent test

**Checkpoint**: US1–US3 work independently

---

## Phase 6: User Story 4 - Detect and respond to AI threats and incidents (Priority: P2)

**Goal**: Operations and security know the AI threats, their detection, and how to contain them within target.

**Independent Test**: For the eight sample threats, name preventive control, detection, and containment; contain a sample Critical incident within 4 hours using documented controls (spec US4, SC-003, SC-010).

- [ ] T023 [P] [US4] Create `docs/05-security-compliance-responsible-ai/threat-protection.md`. It covers:
  - built-in protections by stage (prompt ingress block lists and classifiers for prompt injection and jailbreak, hidden Unicode sanitization, DLP; grounding controls; web search domain exclusions; response classifiers and Safe Links; citations); jailbreak detections surface in the Microsoft Defender portal and audit (`JailbreakDetected`); Defender for Office 365 Plan 2 detects prompt injection in inbound email [S-117], [S-237], [S-103];
  - the threat scenarios table "Scenario | Preventive control | Detection (license, status) | Containment | Evidence" with the eight scenarios from the data model and quickstart SC-003 (FR-015);
  - detection capabilities with license and status: Insider Risk Management "Risky AI usage" with Adaptive Protection (E5) [S-225]; Communication Compliance for Copilot interactions (E5 plus Copilot) [S-226]; Defender for Cloud Apps generative AI discovery (E5) [S-120]; Defender real-time protection for Agent 365 tool invocations (Agent 365 license) [S-227]; Microsoft Security Dashboard for AI (licensing not documented) [S-118]; Cowork-specific Defender coverage not documented by Microsoft (verified <date>);
  - generic diagram `D-05-13` (attack path from injected content to action with control points).
- [ ] T024 [US4] Create `docs/05-security-compliance-responsible-ai/diagrams/threat-protection.drawio.svg` and embed it in `threat-protection.md` (depends on T023). It is `D-05-14`:
  - **Boundaries**: content sources (mail, documents, web pages as generic glyphs); Microsoft 365 Copilot and Copilot Cowork (built-in protections); Microsoft Defender (labeled shape: Defender for Office 365, Defender for Cloud Apps, Defender XDR); Microsoft Purview (labeled shape: Insider Risk Management, Communication Compliance, audit); Microsoft Sentinel (official Azure icon, optional, billed separately).
  - **Numbered steps**: injected content arrives, built-in classifiers check, risky use detected, alerts correlated, analyst investigates.
- [ ] T025 [P] [US4] Create `docs/05-security-compliance-responsible-ai/incident-response.md`. It covers:
  - the severity table "Severity | Definition | Triage | Containment | Root cause review" with the North Star default targets verbatim (FR-016);
  - the process states detected → triaged → contained → investigated → recovered → reviewed; roles link to the "AI incident response" row in `../04-governance-operating-model/decision-rights-and-forums.md` (added by T027) instead of restating them;
  - the containment actions table "Action | Where | Who | Effect" using only documented actions: block an agent organization-wide or an agent instance (blocking does not revoke connected-service permissions or credentials) [S-086]; remove the user from every spending policy that selects Cowork (a low limit does not block access; no other single Cowork switch is documented) [S-045], [S-006]; block a plugin, MCP server, or MCP tool [S-084]; revoke sign-in sessions (takes a few minutes) [S-228]; turn off Cowork browsing, models, or web search where needed [S-006], [S-230];
  - investigation evidence: audit `CopilotInteraction` records, activity explorer, eDiscovery [S-103], [S-100];
  - one worked Critical example (an agent sends sensitive data externally) contained within 4 hours (SC-010);
  - lessons learned fed to the quarterly governance review (link `../04-governance-operating-model/monitoring-and-improvement.md`);
  - generic diagram `D-05-15` (incident lifecycle with targets).
- [ ] T026 [US4] Create `docs/05-security-compliance-responsible-ai/diagrams/incident-response.drawio.svg` and embed it in `incident-response.md` (depends on T025). It is `D-05-16`:
  - **Boundaries**: detection (Microsoft Defender and Microsoft Purview as labeled shapes); containment (Microsoft 365 admin center: Agent 365 registry with its official icon, Agents > Tools, Cost management; Microsoft Entra ID for session revocation); investigation (Purview audit and eDiscovery, labeled shape); governance (quarterly governance review).
  - **Numbered steps**: alert, triage, block agent or plugin, remove Cowork access, revoke sessions, investigate, review.
- [ ] T027 [US4] In `docs/04-governance-operating-model/decision-rights-and-forums.md`, add one responsibility table row "AI incident response" with exactly one A (security and compliance reviewer A; operations and support R; platform owner R for ownerless agents and containment in the admin center; AI council I; other roles C or I); if the page exceeds its length justification, update the justification. Then update `docs/12-appendix/diagram-index.md` (`D-05-13` to `D-05-16`) and `docs/12-appendix/source-register.md` (add S-225, S-226, S-227, S-228, S-237 and any other new id cited; `Used in`) (depends on T023–T026)
- [ ] T028 [US4] Run `pwsh -File tools/validate-docs.ps1`, fix failures, and run SC-003 and SC-010 from `quickstart.md`

**Checkpoint**: US1–US4 work independently

---

## Phase 7: User Story 5 - Meet compliance obligations (Priority: P2)

**Goal**: Reviewers map obligations to capabilities and evidence, and know where Microsoft's commitments end.

**Independent Test**: Map record retention, legal hold, data residency, privacy impact assessment, and a regulator inquiry to capability, owner, and evidence (spec US5).

- [ ] T029 [US5] Create `docs/05-security-compliance-responsible-ai/compliance-and-privacy.md`. It covers:
  - audit: Copilot and Cowork interactions logged automatically (`CopilotInteraction`); Audit (Standard) 180 days; Audit (Premium) up to 1 year (E5); 10 years needs an add-on [S-103], [S-229];
  - retention: location "Microsoft Copilot experiences" (separate from Teams chats), also covers Cowork; files referenced by Cowork retained with an auto-apply label policy on cloud attachments; timing (1–7 days processing) [S-104], [S-100];
  - eDiscovery: Copilot activity in the user's mailbox; Cowork transcripts, created files, scheduled prompts, uploads; Premium search needs E5 [S-100], [S-236];
  - residency and EU Data Boundary: Copilot and Copilot Chat follow existing commitments; Cowork stores interaction content at rest in 15 listed geographies; files and custom skills follow SharePoint and OneDrive residency; Anthropic models excluded from the EU Data Boundary until they join starting December 2026; a Cowork-specific EU Data Boundary statement is not documented by Microsoft (verified <date>) [S-105], [S-232], [S-238];
  - the data-handling settings table "Setting | Microsoft default | North Star default, adjustable | Data handling note | Turn-off rule" for web search (on in commercial; DPA, HIPAA, and EU Data Boundary do not apply to generated queries; Bing receives the client IP but not identity), Anthropic models (subprocessor; on in commercial except EU, EFTA, UK; "Anthropic models with Data Retention" is a separate opt-in under Anthropic's terms, not part of the default), Cowork browsing (off by default at Microsoft) [S-230], [S-231], [S-006] (FR-017);
  - the regulatory mapping table "Framework (example) | Obligation | Microsoft capability | Organization responsibility | Evidence | Owner" with rows for the EU AI Act, GDPR, ISO/IEC 42001 (Microsoft Copilot and Copilot Chat in scope; Cowork not listed), and the NIST AI Risk Management Framework, plus Compliance Manager premium templates (EU AI Act, ISO/IEC 42001, NIST AI RMF; not supported for Cowork) [S-234], [S-235], [S-232]; note "Examples only; not legal advice" above the table (FR-018);
  - generic diagram `D-05-17` (obligation to evidence mapping).
- [ ] T030 [US5] Create `docs/05-security-compliance-responsible-ai/diagrams/compliance-and-privacy.drawio.svg` and embed it in `compliance-and-privacy.md` (depends on T029). It is `D-05-18`:
  - **Boundaries**: Microsoft 365 service boundary (Microsoft 365 Copilot, Copilot Cowork as generic glyphs); Microsoft Purview (labeled shape: Audit, retention, eDiscovery, Compliance Manager); data residency (geography glyph); optional connected services (web search, Anthropic as neutral shapes outside the boundary).
  - **Numbered steps**: interaction stored, audited, retained, discoverable, residency applies, optional services leave the boundary under their terms.
- [ ] T031 [US5] Update `docs/12-appendix/diagram-index.md` (`D-05-17`, `D-05-18`) and `docs/12-appendix/source-register.md` (add S-229, S-232, S-234, S-235, S-238 and any other new id cited; `Used in`) (depends on T029, T030)
- [ ] T032 [US5] Run `pwsh -File tools/validate-docs.ps1`, fix failures, and confirm the US5 independent test

**Checkpoint**: US1–US5 work independently

---

## Phase 8: User Story 6 - Operationalize responsible AI (Priority: P3)

**Goal**: The AI council and business owners run a responsible AI practice scaled by risk tier.

**Independent Test**: Complete a full impact assessment outline for a High-tier Cowork scenario (spec US6, SC-005).

- [ ] T033 [US6] Create `docs/05-security-compliance-responsible-ai/responsible-ai.md`. It covers:
  - Microsoft's six principles (fairness, reliability and safety, privacy and security, inclusiveness, transparency, accountability) as the North Star default, adjustable, citing the application card [S-110];
  - the shared responsibility table "Microsoft | Your organization" (Microsoft: safety engineering, evaluations, application cards, built-in protections; organization: use cases, impact assessment, human oversight, transparency to users, monitoring) [S-110], [S-119];
  - the assessment by tier table "Tier | Assessment | Covers | Reviewer" verbatim from the data model, consistent with High-tier evidence in `../04-governance-operating-model/risk-tiers.md` (FR-023);
  - human oversight: Cowork asks for explicit approval of sensitive actions; "Don't ask again" applies only to the current conversation; there is no admin setting for it, so High-tier scenarios rely on enforceable controls (DLP, spending policy and audience scope, plugin and MCP tool blocking, audit review) and acceptable use guidance asks users not to skip approvals for external sends or shared-system changes; Prohibited uses (consequential automated decisions about people without human review) link to section 04 [S-119];
  - transparency to users (AI-generated content disclosure, citations) and monitoring of quality and harms (feedback, Communication Compliance, incident process) with signals fed to the governance review;
  - generic diagram `D-05-19` (assessment flow by tier).
- [ ] T034 [US6] Create `docs/05-security-compliance-responsible-ai/diagrams/responsible-ai.drawio.svg` and embed it in `responsible-ai.md` (depends on T033). It is `D-05-20`:
  - **Boundaries**: makers and business owners; reviewers (platform owner, security and compliance reviewer, AI council); Copilot Cowork (approval prompts); monitoring (Microsoft Purview Communication Compliance as a labeled shape; feedback).
  - **Numbered steps**: assessment by tier, review, decision, approval prompts in use, monitoring, findings to governance review.
- [ ] T035 [US6] Update `docs/12-appendix/diagram-index.md` (`D-05-19`, `D-05-20`) and `docs/12-appendix/source-register.md` (any new id cited; `Used in`) (depends on T033, T034)
- [ ] T036 [US6] Run `pwsh -File tools/validate-docs.ps1`, fix failures, and run SC-005 from `quickstart.md`

**Checkpoint**: All user stories complete

---

## Phase 9: Section Overview and Cross-Cutting Updates

**Purpose**: Rewrite the overview, replace the old diagrams, and update shared files

- [ ] T037 Rewrite `docs/05-security-compliance-responsible-ai/index.md` completely as the section overview per `contracts/security-page.md`. It contains:
  - a summary;
  - a short note listing the licenses the baseline requires (Microsoft 365 E5 plus Microsoft 365 Copilot (Premium); extras for Microsoft Agent 365, Microsoft Entra ID Governance, Microsoft Sentinel) with a link to `../03-licensing-and-cost/purchasing-and-bundles.md` (FR-007);
  - a reading path table linking all nine pages with the question each answers (SC-008);
  - the combined mapping table "Zero Trust step or Copilot controls capability | North Star page" for the seven Zero Trust layers and the three areas of the Copilot controls security and governance pillar, noting that neither names Copilot Cowork (verified date) [S-107], [S-102] (FR-009);
  - key recommendations; known limitations (preview items with dates; government and sovereign cloud caveats).
  Remove content now homed on subpages. Keep deferred entries "threat model and red-team scenarios for skills and plugins (deepen in 06-extensibility)" and "tenant-specific label taxonomy and DLP policy catalog (deepen in 12-appendix)". New generic diagram `D-05-01` (security, compliance, and responsible AI at a glance) replaces the old one (FR-002).
- [ ] T038 Replace the product-specific overview diagram with a new reference-style `docs/05-security-compliance-responsible-ai/diagrams/security-overview.drawio.svg` embedded in `index.md`, and delete `docs/05-security-compliance-responsible-ai/diagrams/protection-flow.drawio.svg` (depends on T037). It is `D-05-02`:
  - **Boundaries**: identity and devices (Microsoft Entra, Intune); Microsoft 365 Copilot and Copilot Cowork; data protection (Microsoft Purview labeled shape); agents and extensions (Microsoft Agent 365); threat protection (Microsoft Defender labeled shape); compliance (audit, retention, eDiscovery).
  - **Numbered steps**: across access, data, agents, threats, compliance, and responsible AI review.
- [ ] T039 In `docs/09-measurement-kpis/index.md` (placeholder section; minimal edits), extend `SEC-L` (add: wave scope sites remediated per closure criterion, label coverage, users under the Conditional Access default) and `SEC-O` (add: AI incidents by severity contained within target) and their data sources, without new KPI ids or rows (FR-019). If the page then exceeds 900 words, add a one-sentence `length-justification`.
- [ ] T040 In the stage table of `docs/10-roadmap-maturity/index.md` (no new column), append a short "Security evidence: …" clause to each stage's Exit criteria (Foundation: baseline controls in place, Conditional Access tested in report-only; Controlled pilot: Conditional Access enforced for the pilot group, pilot wave closed, labeling baseline on; Production: Conditional Access enforced for all users, incident containment tested, audit retention verified; Scale: regulated-unit pattern applied; Agentic enterprise: High-tier impact assessments current) and align the existing mandatory-control wording with the baseline. If the page then exceeds 900 words, add a one-sentence `length-justification` instead of removing content (FR-020, SC-011).
- [ ] T041 In section 04, replace each "Deferred: control configuration detail (deepen in 05-security-compliance-responsible-ai)" entry in `docs/04-governance-operating-model/data-governance-oversight.md`, `decision-rights-and-forums.md`, `policy-framework.md`, and `risk-tiers.md` with a pointer to the most specific section 05 page (for example the control baseline or data protection page). Every page must keep at least one Deferred entry; if none remains, keep an existing still-deferred topic such as "tenant-specific label taxonomy and DLP policy catalog (deepen in 12-appendix)" (FR-022, SC-009).
- [ ] T042 Update `docs/12-appendix/diagram-index.md` (new titles and source paths for `D-05-01`, `D-05-02`), `docs/12-appendix/traceability.md` (Control plane, Data and action plane, and Observability products: Conditional Access with compliant device, Entra Agent ID, DLP for Copilot, Insider Risk Management, Communication Compliance, Defender, audit and retention; products and sections only, requirement ids stay from feature 001), and `docs/12-appendix/revalidation-checklist.md` (security items: Purview Cowork matrix, DLP statuses, Conditional Access targeting, Anthropic and EU Data Boundary, web search data handling, Cowork browsing default, Entra Agent ID preview items, licensing split per [S-236], ISO/IEC 42001 scope) (depends on T037, T038)
- [ ] T043 Update `docs/contributing.md`: topic lookup rows for each new security page; follow-up topics (remove the resolved rows "03 | Spending policy templates for regulated business units" and the section 04 row for control configuration detail and the wave remediation runbook; re-point "08 | Network, proxy, and identity configuration runbooks" to 08-integration-workflows; keep "05 | Threat model…" and "05 | Tenant-specific label taxonomy…"; add new section 05 deferred topics). Update the section 05 row purpose in `docs/README.md` (depends on T037)
- [ ] T044 Search all docs for statements that conflict with the new security content and fix them: "custom assessments in preview", references to `protection-flow.drawio.svg` or the old D-05-01 and D-05-02 titles, Conditional Access statements that target Copilot directly, "DSPM for AI" used for the current version, Cowork browsing or Anthropic defaults, DLP for Copilot described as E3, and security statements in `docs/02-target-architecture/index.md`, `docs/03-licensing-and-cost/*.md`, `docs/04-governance-operating-model/*.md`, `docs/06-extensibility/index.md`, `docs/10-roadmap-maturity/index.md`. Record any substantive correction in `docs/12-appendix/decision-log.md` (Constitution III).

---

## Phase 10: Polish & Validation

- [ ] T045 Run `pwsh -File tools/validate-docs.ps1` across all docs and fix remaining failures and warnings. Confirm that pages above 900 words appear only as accepted NOTEs with a justification, and that `git ls-files docs/assets` prints nothing. Read each section 05 page and confirm every product or licensing statement carries an `[S-nnn]` citation, every preview, limited, or changing item has a status and date, and every E5 or extra-license control has an E3 fallback (SC-006, SC-007).
- [ ] T046 Render all section 05 Mermaid diagrams with Mermaid and all section 05 `.drawio.svg` files. Check that numbered markers match each Steps list, labels do not overlap, diagrams read in grayscale, legends list only the icons and gaps shown, and only official icons are used (no Copilot Studio, Wikimedia, Defender for Cloud standing in for Defender XDR, or Azure Information Protection standing in for Purview).
- [ ] T047 Spot-check five security claims against Microsoft Learn (DLP external email for Cowork, Cowork Purview matrix, Anthropic EU Data Boundary status, Cowork browsing default, Audit Premium retention) and record claim, source id, and outcome for the PR description (SC-006)
- [ ] T048 Run the reader tests in `specs/004-security-compliance-rai/quickstart.md` (SC-001 to SC-005, SC-008, SC-010, SC-012) and the cross-section checks (SC-009, SC-011), and record the results for the PR description
- [ ] T049 Commit with Conventional Commit messages, push the branch, and open a pull request titled `docs(security): add security, compliance, and responsible AI guidance`. Include the constitution compliance check, spot-check results, and reader test results, using `--body-file`.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: none
- **Foundational (Phase 2)**: depends on Setup; blocks all stories (glossary, first sources, decisions). New sources are added per story by the register tasks.
- **User Stories (Phases 3–8)**: depend on Foundational. Pages are separate files and can be written in parallel, but shared files (`docs/12-appendix/*`, sections 03, 04, 08) are edited one task at a time.
- **Overview and cross-cutting (Phase 9)**: depends on all story pages existing (the reading path links them)
- **Polish (Phase 10)**: depends on all previous phases

### User Story Dependencies

- **US1, US2 (P1)**: independent after Foundational
- **US3, US4, US5 (P2)**: independent; US4 incident response links the identity page (session revocation) and the agent security page, both of which exist before validation
- **US6 (P3)**: independent; links the threat and incident pages for monitoring

## Parallel Example: After Phase 2

```text
Task: "Create docs/05-security-compliance-responsible-ai/control-baseline.md ..."
Task: "Create docs/05-security-compliance-responsible-ai/data-protection.md ..."
Task: "Create docs/05-security-compliance-responsible-ai/oversharing-remediation.md ..."
Task: "Create docs/05-security-compliance-responsible-ai/identity-and-access.md ..."
Task: "Create docs/05-security-compliance-responsible-ai/agent-and-extension-security.md ..."
Task: "Create docs/05-security-compliance-responsible-ai/threat-protection.md ..."
Task: "Create docs/05-security-compliance-responsible-ai/incident-response.md ..."
```

`compliance-and-privacy.md` (T029) and `responsible-ai.md` (T033) can also start in parallel; they are not marked `[P]` only because each is the single page of its story.

## Implementation Strategy

### MVP (User Story 1)

1. Phases 1 and 2
2. Phase 3 (control baseline)
3. Validate and review

### Incremental Delivery

1. US1 → US2 (P1: baseline, data protection, oversharing)
2. US3 → US4 → US5 (identity and agents, threats and incidents, compliance)
3. US6 (responsible AI)
4. Overview rewrite, cross-section updates, consistency sweep, and polish, then PR

### Notes

- Never commit icon sets, customer data, or tenant identifiers
- Commit after each phase with `type(scope): description`
