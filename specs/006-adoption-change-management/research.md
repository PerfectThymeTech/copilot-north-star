# Research: Adoption and Change Management

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md) | **Verified**: 2026-11-19 on Microsoft Learn and Microsoft's official adoption site (commercial cloud)

Full verification notes with quotes are kept outside the repository (session research report). This file records the decisions and the facts the pages must respect.

## R1 – Page structure

- **Decision**: Rewrite the overview and add eight pages: `adoption-strategy.md` (US1), `personas-and-scenarios.md` (US2), `training-curriculum.md` (US2), `champions-and-community.md` (US3), `change-management.md` (US4), `communication-templates.md` (US4), `support-and-feedback.md` (US5), `measuring-adoption.md` (US6). Keep the folder name `07-adoption-change`.
- **Rationale**: Mirrors sections 03 to 06 (flat pages, one question per page). Templates are long and reusable, so they get their own page instead of pushing the change management page far past 900 words.
- **Alternatives considered**: One page per user story (six pages; change management plus templates would exceed about 1,500 words); templates in the appendix (they are adoption content and belong in section 07).

## R2 – Naming

- Learn now uses "Microsoft Copilot" as the umbrella name ("The Microsoft 365 Copilot app is now called Microsoft Copilot") while the Success Kit and Cowork pages still say "Microsoft 365 Copilot"; the app URL appears as `copilot.cloud.microsoft` on Learn and `m365.cloud.microsoft` on the adoption site [S-147], [S-289].
- **Decision**: Keep the glossary name "Microsoft 365 Copilot" (DR-025) and note the Learn name once on the overview; avoid hard-coding the app URL in templates (use `<Copilot app link>`).

## R3 – Microsoft adoption framework and waves (US1)

- Microsoft's official guidance is split: the Learn IT admin guide gives five steps (get ready and use the adoption site; choose the license; get apps and network ready; set up Copilot and assign licenses; send a welcome email and enable feedback) and recommends completing the readiness assessment first [S-145]; the User Enablement Guide uses four phases: Get ready, Onboard & engage, Deliver impact, Extend & optimize, with a parallel technical readiness workstream [S-151]; the leaders page uses Set the strategy, Get ready, Launch Copilot, Track impact [S-288]. Old adoption URLs redirect to the current hub and Learn `/copilot/adopt/` pages [S-149], [S-145].
- The Copilot Success Kit contains the Implementation Summary Guide, User Enablement Guide, Technical Readiness Guide, Scenario Library, an adoption checklist, user engagement templates, and digital assets [S-150].
- **Decision**: Use the four User Enablement Guide phases as the phases inside every wave (prepare = Get ready; launch = Onboard & engage; support = Deliver impact; review = Extend & optimize) and the IT admin steps as the technical readiness checklist; state that Microsoft pages use different phase names (verified 2026-11-19). Wave sizes, durations, and the organization-wide launch condition are North Star defaults (clarifications) linked to the section 10 stage gates.

## R4 – Readiness and the organization-wide launch (US1)

- The Copilot readiness report shows eligibility for licenses [S-157]; Cowork access is granted only through a spending policy that selects Cowork ("A low credit limit doesn't block access") [S-006]; Cowork for work or school accounts is generally available [S-021].
- **Decision**: Readiness checklist rows link to their homes (license and Cowork access 03, oversharing wave closure 05, stage gate 10) and add adoption criteria: communications and support ready, manager briefing at 80%, Cowork module completed for Cowork users. The organization-wide launch is the final wave for the remaining Premium and Cowork users and follows at least two closed waves (the pilot wave plus at least one standard wave) and a stable kit (the last closed wave met the support targets and its review required no new template, training module, or support process); the Copilot Chat light track is open to all employees from the Controlled pilot stage once the Identity and access controls of the section 05 security control baseline (MFA plus compliant device through Conditional Access) cover all employees who can reach Copilot Chat, otherwise from the Production stage, when section 10 requires Conditional Access for all users; independent of waves. A 300-user worked example shows how to adjust the defaults for an organization smaller than one standard wave; the section 10 Production evidence reads "pilot and one further wave closed", so the pilot plus the organization-wide launch meets it there (analysis 2026-11-19).

## R5 – Personas and scenarios (US2)

- The Scenario Library in the Success Kit provides scenarios by function [S-150]; Prompt Gallery lives inside Copilot and Copilot Chat [S-280]; the standalone Prompt Lab app was discontinued (support page, not cited). Microsoft pre-installs or pre-pins only Researcher and Analyst; admins can install agents to Copilot or make them available to users [S-286]; pinning and assigning agents to users or groups are basic governance actions included with Microsoft 365 Enterprise, Business, Education, and Frontline plans [S-081]; the Plugins page shows Built by your org [S-254]; admin control of the "Featured" section is not documented (verified 2026-11-19).
- **Decision**: Persona scenario table uses the section 03 license personas and section 06 maker personas; scenarios per host with cross-industry examples; approved agents come from the section 06 catalog and are installed or pinned by audience.

## R6 – Training (US2)

- End-user path "Draft, Analyze, and Present with Microsoft Copilot" (MS-4018) [S-281]; admin path "Explore Microsoft 365 Copilot and agent administration" [S-282]; the earlier user enablement path MS-4007 now redirects to the adoption hub [S-149]. Microsoft Copilot Academy in Viva Learning: available to all Microsoft 365 users, enabled by default, eight languages; knowledge administrators can restrict it to Copilot-licensed users [S-279]. In-app Copilot onboarding is a Frontier (preview) feature, Windows and web, English only, about 10–15 minutes [S-148]. No manager-specific Learn path was found (verified 2026-11-19).
- Cowork user facts for the Cowork module: users approve each action before it happens [S-021]; credits used, remaining, and reset date appear under Settings > Usage, and the `/cost` command (no credits used) works in Chat, Cowork, and Code [S-285]; users can request more credits [S-289]; Microsoft's pilot charter and scorecard for a Cowork workflow [S-284]; prerequisites [S-283].
- **Decision**: Curriculum tracks: Copilot Chat basics (everyone, via Copilot Academy), Premium onboarding (within two weeks), Cowork module (gate), manager briefing (organization content), champion track, maker track (link 06), administrator track (MS admin path). Languages and accessibility: prefer Copilot Academy languages, captioned live sessions, and accessible materials; in-app onboarding is English only (label). Copilot Academy stays available to all users (North Star default, adjustable), because the light track depends on it (analysis 2026-11-19).

## R7 – Champions and community (US3)

- No official source documents a champion ratio or time commitment; the champion guide says duties are part of day-to-day work alongside the core job (verified 2026-11-19) [S-152], [S-290]. The Microsoft Champions Community is a free program [S-153]. The Viva Engage Copilot adoption community needs no Viva Suite or Copilot license [S-140].
- Frontier: preview; admins enroll all users or specific users and groups; AI Administrator, Security Administrator, or Office Apps Administrator; no Copilot license is needed to enroll; newly published Frontier agents are available only to Frontier-enrolled users [S-223].
- **Decision**: Champion ratio, time, recognition, and the Frontier subset are North Star defaults (clarifications), stated as not Microsoft guidance. Do not cite third-party ratio figures. The Frontier subset is the default named audience of the section 11 Pilot step; the section 11 Pilot row links to section 07 (analysis 2026-11-19).

## R8 – Change management and communication (US4)

- The Learn guide covers a welcome email, organizational messages, and enabling feedback [S-146]; organizational messages from the Copilot usage report can target users inactive for 30 days, with weekly, monthly, or bi-monthly frequency; this built-in message uses premade text (three message types linking to Microsoft help), appears as a Windows 11 notification or, for the Teams variant, in Teams, and can be restricted to Microsoft 365 groups, [S-146], [S-147]; the full organizational messages experience (verified 2026-11-19) supports fully custom messages in tenants with a Microsoft 365, Office 365, or Windows Enterprise E3 or E5 license after approval by an Organizational Messages Approver; authors need the Organizational Messages Writer role; the "Inactive Copilot users" usage segment reaches licensed users with no Copilot use in the prior 28 days on Windows surfaces (Windows 11 Enterprise 24H2 or 25H2, Microsoft Entra joined or hybrid joined devices); email is limited to eight premade templates; usage targeting for Teams notifications is described inconsistently [S-291]; the Success Kit provides user engagement templates [S-150]. The Viva Insights privacy page says some countries or regions require consulting employee representatives or a works council, naming Germany and the Netherlands as examples [S-155].
- **Decision**: Templates are North Star text with placeholders, aligned with Microsoft's welcome email and organizational messages; the North Star 30-day notice with the re-enablement offer goes as a custom organizational message to the "Inactive Copilot users" segment (no names visible), with a manager email only when identifiable reports are approved and open champion sessions for users the message cannot reach; Microsoft's premade usage-report message is the alternative for tenants without custom messages (analysis 2026-11-19); works council content is "Examples only; not legal advice".

## R9 – Support and feedback (US5)

- Six feedback policies are managed in the Cloud Policy service (or Group Policy): access feedback portal; submit feedback to Microsoft; receive in-product surveys; include screenshots and attachments; allow Microsoft to follow up (shares the user's contact details for follow-up and enables feedback status notifications); include log files and relevant content samples ("Examples may include Microsoft Copilot prompt and response interactions"). "Not Configured" behaves as enabled; Microsoft recommends enabling feedback and content samples [S-162]. Applicability to Copilot Chat and Cowork specifically is not documented (verified 2026-11-19).
- **Decision**: North Star default keeps feedback and surveys on, turns screenshots and attachments and log files and content samples off, turns Microsoft follow-up off (a direct contact path to users outside the support model), and leaves feedback portal access at Microsoft's default; this deviates from Microsoft's recommendation, so the page states Microsoft's default and recommendation and the rationale (prompts and responses can contain organizational data; consistent with section 05 data handling). Record a decision record. The defaults live as one row in the section 05 control baseline settings table, the single home of data-handling settings; section 07 explains the feedback loop and links to it (analysis 2026-11-19).

## R10 – Measurement and privacy (US6)

- Copilot Dashboard: no Viva Insights or Copilot license needed to view; a tenant with at least one Copilot license gets adoption and Copilot Chat insights and readiness; agent insights, benchmarks, manager view, and delegation need at least 50 Copilot or 50 Viva Insights licenses (wording differs on the Copilot Analytics page) [S-141], [S-287]. Minimum group size defaults to 10 and must be at least 5; set by AI Administrator or Viva Insights Administrator; takes effect within 24 hours (another Viva page cites five) [S-154], [S-155]. Managers see aggregated team insights only [S-156].
- Admin center: the Copilot usage report shows per-user last activity [S-182]; Copilot Chat usage covers unlicensed users [S-158]; Cowork usage report [S-180]; Agents usage report (preview) [S-256]; "Conceal user, group, and site names in all reports" is on by default, Global Administrators change it, and showing identifiable information is an audited event; "Usage Summary Reports Reader (with no user details)" is a viewer role [S-159]. Adoption Score has an AI adoption category (100 = every licensed user active on at least 12 of the past 28 days; Cowork not listed) [S-161].
- **Decision**: Group-level reporting through the Copilot Dashboard with a minimum group size of at least 10 (North Star default). The section 03 license review needs identifiable last-activity data: keep concealment on unless the organization's privacy assessment (and works council consultation where required) approves identifiable reports; if approved, limit roles with user details (for example Reports Reader) to the cost owner and platform owner and give other viewers Usage Summary Reports Reader. Without approval, use the group-level fallback: the 30-day organizational message still reaches inactive users (Microsoft selects recipients; whether concealment affects usage targeting is not documented, verified 2026-11-19), open champion sessions for low-usage groups, and no manager notice; license decisions follow a group-level rule homed in section 03 (the cost owner decides per licensing group from Copilot Dashboard usage; no per-user reclamation) (analysis 2026-11-19). Record a decision record and add the factual note and the group-level rule to the section 03 license lifecycle page.

## R11 – Icons

- No official product icons exist for Viva Engage, Viva Insights, Viva Learning, Viva Pulse, Microsoft 365 Copilot, or Copilot Cowork; the Microsoft 365 icon page is archived and provides generic glyphs [S-002]. Reuse the official sets (Microsoft 365 generic glyphs, Entra, Azure, Power Platform Agent 365 icon); Viva products, Copilot, Cowork, and the admin center use generic glyphs or labeled neutral shapes, stated in the Legend.

## R12 – Cross-section changes

- Section 09: extend ADO-L (light track reach, Copilot Academy completion, champion coverage), ADO-O (retained Premium and Cowork users per wave), VAL-L (scenarios per persona with baseline), VAL-O (wave outcomes versus baseline); no new ids. Adoption Score AI adoption as an optional source [S-161].
- Section 10: "Adoption evidence:" per stage (Foundation: adoption strategy and wave plan approved; Controlled pilot: pilot wave closed, champions active; Production: light track open, pilot and one further wave closed, support targets met; Scale: organization-wide launch done, re-enablement running; Agentic enterprise: Cowork module and Frontier subset sustained).
- Section 03: re-point "industry-specific persona catalogs" (cross-industry examples in 07; industry catalogs stay deferred to 08 worked examples) and "user and manager notification templates" (to 07 templates); add the concealment note (R10).
- Section 05: add one "In-product feedback to Microsoft" row to the control baseline default settings table (R9).
- Section 06: re-point the maker curriculum and community entry to 07.
- Section 11: the Pilot row names the Frontier subset as the default audience and links to 07 (R7).
- Section 10: re-point "calendar-based rollout plan" to the wave calendar template; Section 11: re-point "communication templates for adopted features".
- Contributing follow-up topics; glossary; decision log; traceability (Adoption and enablement, Users and personas); revalidation checklist; diagram index; README.

## New sources

Section 07 free ids S-145 to S-159, S-161, S-162, then S-279 onward. All URLs resolved on 2026-11-19. Existing sources reused include S-002, S-005, S-006, S-020, S-021, S-044, S-073, S-081, S-100, S-140 to S-144, S-180, S-182, S-184, S-220 to S-226, S-254, S-256.

| Id | Title | URL | Page date |
|---|---|---|---|
| S-145 | Microsoft Copilot adoption and onboarding guide for IT admins | https://learn.microsoft.com/en-us/copilot/adopt/enablement-resources | 2026-11-04 |
| S-146 | Welcome users, create organizational messages, and enable feedback for Microsoft Copilot | https://learn.microsoft.com/en-us/copilot/adopt/enable-users | 2026-11-04 |
| S-147 | Drive adoption with Microsoft Copilot Usage report Organizational Messaging | https://learn.microsoft.com/en-us/copilot/adopt/track-copilot-adoption | 2026-11-04 |
| S-148 | Roll out Microsoft Copilot onboarding (Frontier) | https://learn.microsoft.com/en-us/copilot/adopt/roll-out-copilot-onboarding | 2026-11-04 |
| S-149 | Microsoft Copilot – Microsoft Adoption | https://adoption.microsoft.com/en-us/copilot/ | not shown |
| S-150 | Copilot Success Kit – Microsoft Adoption | https://adoption.microsoft.com/en-us/copilot/success-kit/ | not shown |
| S-151 | User Enablement Guide for Microsoft 365 Copilot (Copilot Success Kit) | https://adoption.microsoft.com/files/copilot/3_UserEnablementGuide_Microsoft365Copilot.pptx | file dated 2026-02-20 |
| S-152 | Build a Champion Program guide | https://adoption.microsoft.com/files/champions/Build_Champions_Program_Guide.pptx | file dated 2026-07-27 |
| S-153 | Microsoft Champions Community – Microsoft Adoption | https://adoption.microsoft.com/en-us/champions-community/ | not shown |
| S-154 | Manage settings for the Microsoft Copilot Dashboard, Agent Dashboard, and Viva Insights web app | https://learn.microsoft.com/en-us/viva/insights/advanced/admin/manage-settings-copilot-dashboard | 2026-08-13 |
| S-155 | Advanced analysis privacy | https://learn.microsoft.com/en-us/viva/insights/advanced/privacy/privacy | 2025-12-10 |
| S-156 | Configure manager settings | https://learn.microsoft.com/en-us/viva/insights/advanced/setup-maint/manager-settings | 2026-07-23 |
| S-157 | Microsoft Copilot Readiness Report | https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-readiness | 2026-04-03 |
| S-158 | Microsoft Copilot Chat Usage Report | https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-copilot-usage | 2026-07-10 |
| S-159 | Microsoft 365 Admin Center Usage Reports Overview | https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/activity-reports | 2026-08-28 |
| S-161 | AI Adoption Category in Adoption Score | https://learn.microsoft.com/en-us/microsoft-365/admin/adoption/ai-adoption-score | 2026-05-20 |
| S-162 | Manage Microsoft feedback for your organization | https://learn.microsoft.com/en-us/privacy/microsoft-365/feedback/feedback-manage | 2026-10-13 |
| S-279 | Microsoft Copilot Academy | https://learn.microsoft.com/en-us/viva/learning/academy-copilot | 2026-11-02 |
| S-280 | Understand Prompt Gallery in Copilot | https://learn.microsoft.com/en-us/copilot/manage/copilot-prompt-gallery | 2026-02-06 |
| S-281 | Draft, Analyze, and Present with Microsoft Copilot MS-4018 | https://learn.microsoft.com/en-us/training/paths/draft-analyze-present-microsoft-365-copilot/ | 2026-10-14 |
| S-282 | Explore Microsoft 365 Copilot and Agent Administration | https://learn.microsoft.com/en-us/training/paths/explore-microsoft-365-copilot-agent-administration/ | 2025-10-23 |
| S-283 | Get started with Copilot Cowork | https://learn.microsoft.com/en-us/copilot/cowork/get-started | 2026-09-14 |
| S-284 | Pilot, decide, and operate a Copilot Cowork workflow | https://learn.microsoft.com/en-us/copilot/cowork/guidance/pilot-decide-operate | 2026-11-16 |
| S-285 | Understand your Copilot Credit usage across usage-based billing features | https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-cost | 2026-11-16 |
| S-286 | Agent installation in Microsoft Copilot | https://learn.microsoft.com/en-us/copilot/manage/copilot-agent-install | 2026-05-18 |
| S-287 | Copilot Analytics introduction | https://learn.microsoft.com/en-us/viva/insights/copilot-analytics-introduction | 2026-10-09 |
| S-288 | Microsoft Copilot for AI Leaders – Microsoft Adoption | https://adoption.microsoft.com/en-us/copilot/leaders/ | not shown |
| S-289 | Microsoft Copilot Cowork – Microsoft Adoption | https://adoption.microsoft.com/en-us/copilot/cowork/ai-leader/ | not shown |
| S-290 | Champion Program Best Practices - Service Adoption Specialist | https://learn.microsoft.com/en-us/office365/customlearning/champ_education | 2019-02-01 |
| S-291 | Organizational messages in Microsoft 365 | https://learn.microsoft.com/en-us/microsoft-365/admin/misc/organizational-messages-microsoft-365 | 2026-07-22 |
