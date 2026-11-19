# Research: Extensibility

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md) | **Verified**: 2026-11-18 on Microsoft Learn (commercial cloud)

Full verification notes with quotes are kept outside the repository (session research report). This file records the decisions and the facts the pages must respect.

## R1 – Page structure

- **Decision**: Rewrite the overview and add eight pages:
  1. `extension-types.md` (US1)
  2. `build-standard.md` (US2)
  3. `release-pipeline.md` (US2)
  4. `connectors-and-actions.md` (US3)
  5. `extension-threat-model.md` (US3, including the vendor review)
  6. `publishing-and-catalog.md` (US4)
  7. `testing-and-operations.md` (US5)
  8. `maker-enablement.md` (US6)
- **Rationale**: Mirrors sections 03 to 05 (flat pages, one question per page). Splitting authoring from the release pipeline and connectors from the threat model keeps tables readable.
- **Alternatives considered**: One page per user story (six pages, several far above 900 words).

## R2 – Platform naming and tooling (changes since the foundation)

- Learn now describes a **plugin** as "an installable package that adds new capabilities"; "a single packaged skill is also a plugin"; agents are "a type of plugin". The user-facing Agent Store is now the **Plugins** page (sections Built by Microsoft, Built by your org, Agents for your team) [S-254], [S-042].
- API and MCP plugins are **agent actions**, not independently installable package capabilities [S-267]. Package-level remote MCP uses `agentConnectors` [S-042], [S-137].
- Recommended pro-code tool: **Work IQ Dev Tools** (`wiqd` CLI) for declarative agents and plugins; Microsoft 365 Agents Toolkit retained for existing projects, lower-level control, and custom-engine agents [S-129], [S-261]. **Status conflict on Learn (re-verified 2026-11-18)**: the plugin prerequisites page and the MCP and API plugins page (both updated 2026-11-16) say "generally available"; the Cowork development page (updated 2026-11-17) says "The CLI is in preview", and the federated connectors overview (updated 2026-11-16) says "Work IQ Dev Tools (preview) … experimental, prerelease tools". The choose-tools page calls it the default path without a status; the custom federated connector setup page no longer mentions it. Pages state the conflict with date [S-267], [S-125], [S-164].
- The MCP server Requests tab is still labeled preview and tool-level control is still rolling out (re-verified 2026-11-18) [S-084]. With the Work IQ Dev Tools conflict, the section 04 preview rule applies to High-tier releases: at least one generally available or manual control (validation on upload in the admin center and manual review of the approval record) accompanies any preview tool or feature.
- Plugin guidance increasingly canonicalizes under `/en-us/plugins/…`; existing source URLs still resolve. Record in the decision log; revalidate.
- The Cowork development page mentions "Plugin Builder (formerly Agent Builder)"; every other page says Agent Builder. Keep "Agent Builder" and note the variant.
- **Decision**: Update terminology in the glossary (plugin as installable package; Plugins page; Work IQ Dev Tools) and record DR entries.

## R3 – Extension types and hosts (US1)

- Skills: Agent Skills open standard; `SKILL.md` with `name` (1–64 characters, kebab-case, matches folder) and `description` (1–1,024); body under about 5,000 tokens; `references/` loaded on demand, `scripts/` executed. Hosts: Copilot Cowork, Copilot Chat (generally available), declarative agents (up to 8 skills per agent, not reusable across agents, sandboxed scripts without network) [S-125], [S-133], [S-132], [S-121]. Cowork: up to 50 custom skills; direct upload limits (1 MB `.md`; archives 10 MB compressed, 50 MB uncompressed, 100 files) [S-258].
- Plugins: Cowork plugins contain skills, connectors, or both; up to 20 skills and 10 connectors per package; app manifest 1.28 to 1.30 (latest 1.30); `color.png` and `outline.png` icons; not supported on Cowork mobile; Claude `commands/`, `agents/`, `hooks/` not supported [S-125], [S-250], [S-007].
- No-code agents (Agent Builder): no actions that integrate external services; not in Teams group or 1:1 chats; publishing to the org catalog needs admin approval; admins choose who can share [S-131], [S-265].
- Declarative agents: schema 1.9 (latest on Learn); instructions up to 8,000 characters; up to 10 actions; up to 8 skills; 15 capability types; knowledge availability depends on license or usage-based billing [S-139], [S-269].
- Custom-engine agents: built with Microsoft 365 Agents SDK (C#, JavaScript, Python) or other SDKs; hosted by the organization outside Microsoft 365 at additional cost; app manifest 1.21 or later; appear under Built by your org [S-263], [S-262], [S-025].
- **Decision**: Comparison table with these facts; decision path smallest-first; custom-engine agents never below Medium (clarification).

## R4 – Build standard and pipeline (US2)

- Authoring rules from Learn: no secrets in `SKILL.md`; credentials referenced through a vault (`referenceId`), never in the manifest; manifest root rejects unknown fields; required developer privacy and terms URLs [S-125], [S-137].
- CI/CD: Learn documents Work IQ Dev Tools in pipelines (pull-request validation, candidate build, release submission; offline `validate` and `publish --dry-run`; GitHub Actions and Azure Pipelines fragments); "This workflow doesn't automate administrator approval"; refresh-token pipeline authentication "not yet released or fully validated"; separate test and production tenants are optional [S-134]. Agents Toolkit CLI CI/CD templates exist for Agents Toolkit projects [S-264].
- Validation: `wiqd plugin validate --mode package` uses the same App Validation Library as upload; responsible AI validation runs at sideload and publish and blocks publishing on failure [S-135], [S-253].
- Update and rollback: Learn does not document package replacement or rollback for manual upload; "Don't assume that a new upload replaces an existing entry or preserves its availability settings" [S-268]. Cowork users re-share an updated plugin [S-007].
- **Decision**: Pipeline stages validate → package → test → approve (manual, by tier) → publish; Medium and High extensions published to the organization through the admin center require source control and the pipeline, with a platform team shared pipeline for business makers' Medium-tier skills-only plugins (clarification and analysis); personal and user-shared extensions are user-managed because no tenant control prevents them [S-126]; version bump on every release; rollback by redeploying the previous package version and verifying availability settings (North Star practice, labeled).

## R5 – Connectors and actions (US3)

- Synced Copilot connectors index into Microsoft Graph with ACLs; crawl 15 minutes to 12 hours; incremental crawls do not update permissions; data stored in the tenant region; deployed by AI Administrator [S-163].
- Federated connectors fetch live through MCP with the user's identity; write tools default to "Needs approval"; custom federated connectors created by Global Administrator or AI Administrator; auth Entra SSO, OAuth 2.0, or none; changes take up to 10 minutes [S-164], [S-260]. The overview page still says read-only (stale; record divergence).
- Remote MCP servers: public HTTPS, TLS 1.2+, run outside the package by the service owner; Cowork needs Streamable HTTP, `tools/call`, under 30 seconds per call [S-137], [S-125].
- Authentication: package-level `None`, `OAuthPluginVault`, `ApiKeyPluginVault`, dynamic client registration (Cowork only), `AzureKeyVault` (1.29+), `ConnectionVault` (dev preview); declarative-agent MCP actions support Entra SSO, DCR, OAuth 2.0, none (API key not supported for MCP; supported for API plugins); API-key MCP auth not available in Cowork [S-138], [S-137].
- Confirmation: Copilot asks before first sending data to a plugin; data-modifying tools require confirmation; MCP `readOnlyHint` drives it; Cowork treats tools without annotations as destructive [S-257], [S-125].
- **Decision**: Pattern table, MCP hosting default from clarification, authentication guidance preferring Entra SSO or OAuth with vault-stored credentials.

## R6 – Threat model and vendor review (US3)

- Microsoft guidance: untrusted sources in custom actions enable prompt injection; enable only agents with trusted knowledge and trusted APIs; no sensitive operations without human intervention [S-252]. Responsible AI validation categories: harmful actions, provoking arguments, bypassing guidelines, copyright [S-253]. Store validation requires disclosure and confirmation for actions and calls served from the verified domain [S-266].
- Publisher verification: Partner Center verified publisher; Microsoft 365 App Compliance Program (Publisher Attestation, Microsoft 365 Certification) [S-252]; "certified external publishers" category used but not defined [S-084].
- **Decision**: Threat model with at least six scenarios and per-tier mitigations; red-team depth from clarification; vendor review questionnaire covering data handling and residency, permissions, publisher verification and certification, security, support, change notification, exit and deletion.

## R7 – Publishing and catalog (US4)

- Paths: share for testing; publish to organization (admin approval); publish publicly via Partner Center. Tenant-distributed packages skip store validation [S-251], [S-125].
- Admin controls: Agents > Settings > Agent and plugin access by publisher category; per plugin All users, No users, or Specific users and groups; Requests tab; block takes effect for new conversations; a single skill in a package cannot be blocked [S-259], [S-255], [S-126].
- Tools registry columns: Name, Status, Type, Publisher (owner and version not documented); Agent registry export includes Version and Owner [S-255], [S-082].
- Cowork user sharing: specific people without approval; org-wide needs approval; no tenant switch [S-126].
- Licensing: Agent Registry inventory and basic governance actions are included with Microsoft 365 plans; policy templates, tenant-wide tool and MCP server control, agent DLP, and Defender tool-invocation blocking need Agent 365 or Microsoft 365 E7 (service description updated 2026-10-01, verified 2026-11-18) [S-081].
- **Decision**: Catalog = registries plus governance record (clarification) for extensions published to the organization; the governance record holds the owner of Tools registry entries, and their version comes from the package manifest in source control, and the governance record links to the source repository; fields mapped to source; 30-day retirement notice (clarification).

## R8 – Testing and operations (US5)

- Testing: developer mode in Copilot Chat; sideload with "Upload custom apps" enabled; Cowork "Only you" upload; dev tunnels for local MCP [S-135].
- Monitoring: Agents usage report (preview; declarative, SharePoint, custom-engine; 7 or 30 days) [S-256]; audit `AgentId`, `AgentName`, `AISystemPlugin`, `CreatePlugin`, `DeletePlugin`; Cowork doesn't show provider details [S-103]; credits per agent in Cost Management [S-065]; Agent 365 data collection licenses needed only for third-party agents [S-081].
- **Decision**: Pre-release test matrix by tier; post-release signals table; recertification triggers linked to section 04.

## R9 – Maker enablement (US6)

- Learn does not prescribe maker personas; Agent Builder sharing settings (All users default, Specific users or groups, No users) and Upload custom apps policy are the documented enablers [S-265], [S-135].
- **Decision**: Persona model from clarification; Agent Builder sharing set to Specific users or groups (trained business makers), expanded to All users at the Scale stage (North Star default, adjustable); templates and a maker community; reuse measures in REU-L and REU-O.

## R10 – Purview and Entra for extensions

- DLP location covers Copilot, Copilot Chat, and Cowork; no declarative-agent-specific DLP documented [S-101]. Copilot Chat skill files are stored in tenant-scoped SharePoint Embedded containers and keep sensitivity labels; user-defined permissions and Double Key Encryption aren't supported [S-133]; label behavior for skills in Cowork and declarative agents is not documented (verified 2026-11-18). The declarative agent manifest has a `sensitivity_label` property [S-139].
- Entra Agent ID: documented for agents extended with the Agent 365 SDK; not documented for declarative or Agents SDK custom-engine agents [S-116].
- **Decision**: Cover on the section 06 pages and link section 05 for configuration: the build standard covers labels on skill files and the `sensitivity_label` manifest property; connectors and actions covers identity per extension type (user-delegated versus application identity; Entra Agent ID scope as documented) and the DLP location; the threat model uses DLP and audit as mitigations.

## R11 – Icons

- Reuse the official sets (Microsoft 365 generic glyphs, Entra, Azure, Power Platform Agent 365). Azure icons can depict hosting of MCP servers (for example App Service, Functions, Container Apps, API Management) where shown as the organization's choice, not a Microsoft requirement. No official icon for plugins, skills, declarative agents, Cowork, or Purview.

## R12 – Cross-section changes

- Section 09: extend REU-L (catalog coverage, search-before-build) and REU-O (reuse count, retired duplicates); no new ids. Replace [S-220] (release notes announcing the report) with the verified Agents usage report page (preview) in REU-O and supersede DR-036.
- Section 10: "Extensibility evidence:" per stage (Foundation: extension types and maker personas agreed; Controlled pilot: catalog live, pilot extensions recorded with tier; Production: pipeline live for Medium and High, threat model applied; Scale: shared templates reused, retirement tested, Agent Builder sharing widened; Agentic enterprise: High tier red-teamed at recertification).
- Section 05: replace the threat model and vendor review deferred entries with pointers.
- Section 08: replace "plugin, skill, and connector build and publish mechanics" with a pointer.
- Glossary, decision log, traceability, revalidation checklist, diagram index, source register, contributing, README.

## New sources

Section 06 free ids: S-129, S-134, S-135, S-137, S-138, S-139, then S-250 onward. All URLs resolved on 2026-11-18. Existing sources reused include S-007, S-024, S-025, S-042, S-065, S-081, S-082, S-084, S-101, S-103, S-116, S-121 to S-128, S-130 to S-133, S-136, S-163, S-164.

| Id | Title | URL |
|---|---|---|
| S-129 | Choose Development Tools for Your Microsoft 365 Copilot Plugin | https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/choose-plugin-development-tools |
| S-134 | Integrate Work IQ Dev Tools into Microsoft 365 Copilot plugin CI/CD | https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-ci-cd |
| S-135 | Test and validate your plugin for Microsoft 365 Copilot | https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/validate-plugin |
| S-137 | Configure Remote MCP Servers for Microsoft 365 Copilot Plugins | https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/configure-plugin-mcp-servers |
| S-138 | Configure authentication for MCP and API plugins in agents in Microsoft 365 Copilot | https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-authentication |
| S-139 | Declarative agent schema 1.9 for Microsoft 365 Copilot | https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/declarative-agent-manifest-1.9 |
| S-250 | Microsoft 365 app manifest schema reference | https://learn.microsoft.com/en-us/microsoft-365/extensibility/schema/ |
| S-251 | Choose how to publish and distribute your plugin | https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/publish |
| S-252 | Plan Data, Privacy, and Security for Microsoft 365 Copilot Extensibility | https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/data-privacy-security |
| S-253 | Responsible AI Validation Checks for Declarative Agents | https://learn.microsoft.com/en-us/plugins/responsible-ai-validation |
| S-254 | Understand Agents in Microsoft Copilot | https://learn.microsoft.com/en-us/microsoft-365/copilot/copilot-agent-store |
| S-255 | Overview of the Tools page in Microsoft 365 admin center | https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-tools-overview |
| S-256 | Microsoft Copilot Agents Usage Report (Preview) - Microsoft 365 admin | https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/microsoft-365-copilot-agents-new |
| S-257 | Confirmation prompts for MCP and API plugins for Microsoft 365 Copilot | https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-confirmation-prompts |
| S-258 | Customize Copilot Cowork | https://learn.microsoft.com/en-us/copilot/cowork/cowork-customize |
| S-259 | Govern access, tools, and connections for plugins and agents | https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/manage |
| S-260 | Set up custom federated connectors - Microsoft 365 Copilot connectors | https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/set-up-custom-federated-connectors |
| S-261 | Microsoft 365 Agents Toolkit - Teams | https://learn.microsoft.com/en-us/microsoftteams/platform/toolkit/overview-agents-toolkit |
| S-262 | What is the Microsoft 365 Agents SDK | https://learn.microsoft.com/en-us/microsoft-365/agents-sdk/agents-sdk-overview |
| S-263 | Custom Engine Agents for Microsoft 365 | https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/overview-custom-engine-agent |
| S-264 | CI/CD templates - Teams | https://learn.microsoft.com/en-us/microsoftteams/platform/toolkit/use-cicd-template |
| S-265 | Share and manage agents built in Agent Builder | https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/agent-builder-share-manage-agents |
| S-266 | Guidelines to Validate Agents - Teams | https://learn.microsoft.com/en-us/microsoftteams/platform/concepts/deploy-and-publish/appsource/prepare/review-copilot-validation-guidelines |
| S-267 | MCP and API plugins for declarative agents | https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/overview-plugins |
| S-268 | Monitor, update, and retire your plugin or agent | https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/improve-plugin |
| S-269 | Plan Licensing and Cost for Microsoft 365 Copilot Extensibility | https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/cost-considerations |
