# Revalidation checklist

Re-verify the items under 'Before each review' before each design authority review (every 2 weeks), and run the full checklist quarterly before the steering review ([Process and currency](../11-continuous-evaluation/process-and-currency.md)). Product names, licensing, and capabilities change quickly, so the sources listed first are the most likely to have drifted.

**Information currency**: This documentation is based on official Microsoft documentation retrieved on the dates in the [source register](./source-register.md). Treat anything older than the latest Copilot or Cowork release it describes as stale until revalidated.

## Before each review

- [ ] Cowork access and credit policy behavior: confirm how usage-based billing, spending policies, and access interact, and whether defaults have changed.
- [ ] Purview support matrix for Cowork: confirm which Purview capabilities support Cowork interactions and where gaps remain.
- [ ] Plugin manifest and tooling versions and authentication options: confirm supported packaging, tooling, and authentication for skills, plugins, and connectors.
- [ ] Microsoft Agent 365 availability and licensing: confirm status, availability, and licensing, and update the labels in the governance section.
- [ ] Preview-to-GA transitions: change any `preview` or `limited` status that has moved, and update the verification date.
- [ ] Regional and cloud limitations: confirm limitations for government and sovereign clouds remain accurately flagged as caveats (commercial cloud is assumed).
- [ ] Icon sets: confirm the download locations, terms, and any new icons for products that previously had none; update the [icon register](./icon-register.md) and the source register notes.

## Licensing and cost items

Pages to update: [Licensing and cost](../03-licensing-and-cost/index.md) and its subpages.

- [ ] License options and prerequisites: eligible plan families, Microsoft 365 E7 contents, Microsoft Copilot Business user cap, and license naming [S-061], [S-069], [S-070].
- [ ] Services billed in Copilot Credits and the Auto-apply new services default [S-062].
- [ ] Spending policy rules: minimum per-user limit, overlap order, asynchronous enforcement, and whether a license is required alongside the policy for Cowork [S-063], [S-045], [S-075].
- [ ] Funding options and consumption order (capacity packs, pre-purchase plan, pay-as-you-go) and how the pre-purchase plan is bought [S-064], [S-074].
- [ ] Copilot pay-as-you-go services and preview status (Copilot Chat, SharePoint agents, Retrieval API) [S-066].
- [ ] Report availability and fields: Copilot usage report last activity date and period views; cost management dashboard views and refresh [S-182], [S-065].
- [ ] Microsoft Agent 365 licensing (stand-alone or with Microsoft 365 E7) [S-081].
- [ ] Copilot Credit Estimator link and official icon availability for Microsoft 365 Copilot and Copilot Cowork [S-071], [S-073].
- [ ] Product Terms and the licensing guide: confirm current entitlement names and prerequisites (for example older "add-on" wording versus newer wording) against Product Terms rather than architecture documentation alone.

## Governance items

Pages to update: [Governance operating model](../04-governance-operating-model/index.md) and its subpages.

- [ ] Copilot controls framing: framework name (formerly Copilot Control System), the three pillars, and whether the overview now names Copilot Cowork or Microsoft Agent 365 [S-085].
- [ ] Microsoft Agent 365 licensing boundary (included with Microsoft 365 plans versus Agent 365 or Microsoft 365 E7) and preview items [S-081].
- [ ] Agent registry cards (agents without owners, unmanaged agents), registry actions, and management rules [S-082], [S-086], [S-087].
- [ ] Plugin, skill, and MCP server controls: publisher categories, audience, the Requests tab (preview), and tool-level control (rolling out) [S-084].
- [ ] Copilot Cowork governance settings: access through spending policies, plugin approval and sharing, model and browsing settings [S-006], [S-126].
- [ ] Microsoft Purview support matrix for Cowork and its gaps [S-100].
- [ ] SharePoint Advanced Management features included with a Microsoft Copilot license [S-092].
- [ ] Administrative roles: AI Administrator, AI Reader, Global Reader, and their limits [S-095], [S-089].
- [ ] Message center screening scope for governance features (Copilot, Cowork, Agent 365, Purview, SharePoint Advanced Management) [S-222].
## Agent 365 settings register items

Review the [Agent 365 settings baseline](../04-governance-operating-model/agent-365-settings.md) by key. Starting evidence: 2026-12-15. For each item compare the cited Learn pages with the tenant, including the path, options, default, role, license and release status. Record the new verification date in the register and refresh the sources. Keep the row's tenant check and safe fallback for each unresolved field. Never infer general availability from a missing preview label.

### Settings and rules

- [ ] S01: License and Status of Microsoft-built access. Verify visibility versus installation when disabled [S-081], [S-087].
- [ ] S02: License and Status of organization-built access. Check store visibility and existing deployments [S-083], [S-087].
- [ ] S03: License and Status of external publisher access. Retest isolation of vetted and unreviewed agents, including at Scale [S-083], [S-087], [S-667].
- [ ] S04: License and Status of User access. Check the default and test opening and creation by licensed and unlicensed makers outside the group [S-087], [S-265].
- [ ] S05: License and Status of Agent Builder sharing. Check named recipients and existing shares under No users [S-087], [S-265].
- [ ] S06: Status of Security templates by agent type. Compare template names, Frontier restrictions and effective policies at activation [S-087], [S-088].
- [ ] S07: License and Status of developer feedback sharing. Check supported agents, recipients and the Microsoft feedback distinction [S-087].
- [ ] S08: License and Status of tags. Verify the tenant limit, who can tag and what deletion removes [S-087].
- [ ] S09: Status of Microsoft agent installation. Check organization-wide scope and preinstallation eligibility [S-086], [S-087].
- [ ] S10: Status of manager reassignment. Test the previous owner's directory manager and Agent Builder scope [S-087].
- [ ] S11: Status of unused-ownerless blocking. Check usage evidence and eligibility against the separate ownership deadline [S-082], [S-087].
- [ ] S12: Status of the one-time template rule. Compare existing identities with new activations and verify exclusions and effective controls [S-087], [S-088].
- [ ] S13: Status of bulk rejection. Check the strict age threshold and exclude mixed decisions from bulk execution [S-087], [S-667].

### Policies

Compare all locked and custom policies with [S-088], and premium coverage with [S-081]. Verify each prerequisite and fallback, not just template membership.

- [ ] P01: Status of automatic audit. Find a test interaction and verify core audit coverage [S-670], [S-488].
- [ ] P02: Status of sensitive-data detection. Trace a synthetic classification to DSPM [S-670], [S-449].
- [ ] P03: Status of automatic AI assessment inclusion. Confirm the agent is in scope [S-670], [S-671].
- [ ] P04: Status of the preview risky agents report. Recheck E7 versus Agent 365 with Entra ID P2 or Microsoft 365 E5 [S-527].
- [ ] P05: License and Status of network visibility for the in-scope agent type and traffic. Verify documented coverage and trace a test destination, or prove the unverified path is blocked [S-081], [S-088], [S-672].
- [ ] P06: Status of preview lifecycle policies. Verify sponsor notifications and agent identity licensing [S-245], [S-641].
- [ ] P07: Status of agent access insights. Check tenant Copilot licensing and manual report creation [S-086], [S-088].
- [ ] P08: Status of site restrictions. Test external sharing separately from content discovery [S-086], [S-088].
- [ ] P09: Status of site and OneDrive access controls. Test direct access by an excluded identity [S-086], [S-088].
- [ ] P10: Status of content permissions insights. Verify the administrator can report a known grant [S-086], [S-088].
- [ ] P11: Status of real-time protection per agent and tool type. Compare preview scope with supported runtime blocking [S-086], [S-227], [S-673].
- [ ] P12: Status of preview agent investigation. Check telemetry collection and permitted hunting tables [S-526], [S-601].
- [ ] P13: Status of Conditional Access for agents. Verify license, identity targeting, Entra authentication and enforced denial [S-322], [S-088].
- [ ] P14: Status of agent access packages. Resolve operator rights, test grant removal and check general availability with P13 before moving either into a High template [S-086], [S-088], [S-093], [S-668].
- [ ] P15: Status of custom attributes. Verify pre-existing definitions, scoped assignments and template support [S-088], [S-669].

### Requests and registry actions

Recheck the core action boundary [S-081], publisher records, export scope, format and available columns [S-082]. Confirm the action works for the specific agent type and host.

- [ ] Q01: Status of Pending review. Check audience, template, consent and rejection steps [S-667].
- [ ] Q02: License and Status of Pending update. Verify Update in store and prior-version access [S-667].
- [ ] Q03: License and Status of Pending activate. Check who can create instances after activation [S-086], [S-667].
- [ ] Q04: Status of Allow user to install. Check Microsoft-only eligibility, unblocking and higher-level restrictions [S-667].
- [ ] A01: Status of publishing. Verify store discovery without preinstallation [S-667].
- [ ] A02: Status of Install. Check targeting, consent and uninstall effects per host [S-086].
- [ ] A03: Status of Block. Verify host coverage and residual connected-service access [S-086].
- [ ] A04: License and Status of Unblock. Confirm tenant scope and remaining restrictions [S-086].
- [ ] A05: Status of Delete. Compare Remove, soft deletion and permanent deletion by publisher record [S-082], [S-086].
- [ ] A06: License and Status of Restore agent. Verify recovery window and restored configuration [S-086].
- [ ] A07: Status of approval. Match each state to the available command and audience [S-667].
- [ ] A08: License and Status of rejection. Check individual and bulk behavior against recorded decisions [S-667], [S-087].
- [ ] A09: Status of owner transfer. Confirm supported shared agents and successor eligibility [S-086].
- [ ] A10: Status of pinning. Check slots, deployment scope and propagation time [S-082].

### Roles

Compare Agents permissions with [S-089]. Verify PIM licensing, activation and removal for each assignment [S-641], including group-based service access.

- [ ] R01: Status of Global Administrator management rights and emergency-only use [S-089].
- [ ] R02: Status of AI Administrator writes and limits on service policies [S-089], [S-086].
- [ ] R03: Status of Global Reader read-only tools and settings [S-089].
- [ ] R04: Status of AI Reader per-review access and denied changes [S-089].
- [ ] R05: Status of Security Administrator registry visibility versus risk remediation and onboarding [S-089], [S-527], [S-673].
- [ ] R06: Status of Security Reader visibility and investigation scope [S-089], [S-527], [S-601].
- [ ] R07: Status of Reports Reader insights and registry access [S-089].
- [ ] R08: Status of User Experience Success Manager visibility without management [S-089].
- [ ] R09: Status of User Account Administrator insights without registry access [S-089].
- [ ] R10: Status of View-Only Audit Logs search permissions [S-488].
- [ ] R11: Status of Purview Data Security AI Viewer metrics versus content access [S-449].
- [ ] R12: Status of Compliance Manager Reader assessment access [S-671].
- [ ] R13: Status of Global Secure Access Administrator network scope [S-095], [S-672].
- [ ] R14: Status of Lifecycle Workflows Administrator agent policy rights [S-245].
- [ ] R15: Status of SharePoint Administrator report and site configuration rights [S-088], [S-095].
- [ ] R16: Status of Conditional Access Administrator agent targeting [S-095], [S-322].
- [ ] R17: Status of access package manager rights within an existing catalog [S-668].
- [ ] R18: Status of Identity Governance Administrator rights versus AI Administrator permissions [S-668], [S-086], [S-088].
- [ ] R19: Status of Attribute Definition Administrator set and definition management [S-669].
- [ ] R20: Status of Attribute Assignment Administrator value assignment, including AI and Global Administrator prerequisites [S-669], [S-088].

## Security items

Pages to update: [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md) and its subpages.

- [ ] Microsoft Purview support matrix for Cowork and Cowork label inheritance limits [S-100].
- [ ] DLP for Copilot, Copilot Chat, and Cowork: status of prompt processing and external email blocking, and Cowork coverage [S-101].
- [ ] Anthropic models: default per region and EU Data Boundary status (joins starting December 2026) [S-231], [S-238].
- [ ] Web search data handling and the "Allow web search in Copilot" policy [S-230].
- [ ] Cowork browsing: verify the worldwide tenant default separately from GCC, the Edge profile permission and site restrictions [S-006], [S-115], [S-657].
- [ ] Microsoft Entra Agent ID preview items and Agent 365 licensing for agent security [S-116], [S-227].
- [ ] E3 versus E5 split for Purview capabilities used by Copilot [S-236], [S-102].
- [ ] ISO/IEC 42001 scope (Copilot Cowork listed or not) and Compliance Manager templates [S-234], [S-235].
- [ ] Built-in prompt injection and jailbreak protections [S-117].

## Identity baseline items

Pages to update: [Identity baseline](../05-security-compliance-responsible-ai/identity-baseline.md), including both diagrams, [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md), [Identity runbook](../08-integration-workflows/identity-runbook.md) and [Connectors and actions](../06-extensibility/connectors-and-actions.md).

- [ ] Resource scope: confirm Enterprise Copilot Platform and Copilot Data Platform in the Office 365 app group. Check Weave / M365 Host App's worldwide audience, group membership and separate availability in the tenant picker. If unavailable, retest the same cohort on All resources [S-113], [S-312], [S-618].
- [ ] Rollout: confirm P1 in E3 and P2 in E5, check report-only guidance and verify the recovery account test before enforcement. Compare both diagrams with current Conditional Access terminology and the registered Entra icons [S-107], [S-108], [S-114], [S-003].
- [ ] Coverage evidence: compare **Resource → Audience**, policy matches and report-only results for Copilot and Cowork separately on compliant and unmanaged devices. Check What If limitations for service dependencies [S-619], [S-490], [S-620].
- [ ] Sessions: recheck default session lifetime for ordinary access and whether Token Protection explicitly supports Copilot or Cowork, not just a client they use [S-621].
- [ ] Human risk: verify the P2 requirement and P1 report limits, MFA and *Every time* at Medium and High sign-in risk, and automatic session controls for High internal user risk remediation. Recheck passwordless recovery and the separate external block, including external members and home-tenant recovery [S-625], [S-622], [S-623], [S-628], [S-629].
- [ ] Recovery prerequisites: retest MFA registration, hybrid password writeback, session revocation and external MFA trust. Check that internal remediation and the external block still target disjoint populations [S-624], [S-627], [S-647].
- [ ] Agent status: the overview had no blanket preview notice on 2026-12-15 [S-322]. Check agent-user targeting, agent risk and execution environments separately (preview, verified 2026-12-15) [S-322], [S-646], [S-527].
- [ ] Subjects: trace each access pattern for the same agent. Check delegated user coverage, app-only identity and blueprint scope, and the limits for API keys, blueprint provisioning and intermediate token exchanges [S-322].
- [ ] App-only blocks: recheck E7 or Agent 365 with P1/E3 for targeting, P2/E5 with Agent 365 for risk outside E7, and E7 for dynamic risk. Verify approved identities remain subject to High risk and no approval exclusions apply on E3 without risk enforcement [S-244], [S-527] (risk preview, verified 2026-12-15).
- [ ] Agent users: confirm *All users* still excludes them. Verify *All agent users*, supported grants and the separate Medium and High risk block before Production enforcement [S-630], [S-646] (preview, verified 2026-12-15).
- [ ] Admin coverage: compare the [task matrix](../05-security-compliance-responsible-ai/identity-baseline.md#admin-tasks) with the recommended roles for phishing-resistant MFA. Check custom and scoped assignments, device compliance and recovery account exclusions [S-637], [S-628], [S-626], [S-642].
- [ ] Copilot and Cowork: distinguish the billing request audience, spending policy edits and billing setup. Recheck AI Administrator and reader permissions, including the provider switch. Look for narrower roles for diagnostic logs and item insights [S-591], [S-045], [S-064], [S-095], [S-231], [S-584], [S-589].
- [ ] Agent 365: verify supported actions by agent type, access package authority and the separation of risk investigation from disposition [S-087], [S-089], [S-086], [S-527] (agent risk preview, verified 2026-12-15).
- [ ] Gateway connections (preview, verified 2026-12-15): compare Azure AI and LiteLLM with Databricks Unity. Check the Microsoft 365 role separately from provider permissions [S-648], [S-653], [S-654], [S-655].
- [ ] Connector roles: verify AI Administrator for synced management and custom federated setup. Recheck source permissions, separate sign-on prerequisites and Search Administrator for prebuilt federated staging, availability and retirement [S-593], [S-330], [S-260], [S-595].
- [ ] Workload roles: check Teams meeting policies, Cloud Policy and the Purview DLP editor's read limits [S-632], [S-633], [S-634], [S-101], [S-635].
- [ ] Role activation: verify PIM licensing for holders, approvers and reviewers, eligibility expiry, activation limits, MFA, justification and independent approval. Reconcile quarterly reviews with the E3 manual fallback and tasks still blocked without PIM [S-638], [S-639], [S-640], [S-641].
- [ ] Group activation: check eligible membership, supported Purview groups and separate licensing for automated PIM for Groups reviews (preview, verified 2026-12-15) [S-636], [S-649], [S-656], [S-650], [S-641].
- [ ] User consent: test an unverified tenant-registered app and a scope outside the low classification. Confirm the custom policy requires all three conditions together and no broader self-consent assignment applies [S-109], [S-651], [S-652].
- [ ] Admin consent: follow the MCP hosting, connector overview and shared connector setup links to [Consent and evidence](../05-security-compliance-responsible-ai/identity-baseline.md#consent-and-evidence). Recheck MCP registration in Requests (preview, verified 2026-12-15) separately from tenant consent. Verify setup and grant roles, reviewer designation, prior approval for Graph application permissions, notifications, reminders and 14-day expiry [S-084], [S-643], [S-644], [S-645].

## SharePoint oversharing controls

Update the [control register, sharing defaults and lifecycle plan](../05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md). For each row, recheck the path, PowerShell, license, status, verification date and rollback against Microsoft guidance. Check the rationale and runbook when a value changes.

- [ ] Restricted Content Discovery: confirm delegation stays off, check OneDrive exclusion, propagation time and recently accessed files against both articles [S-092], [S-658].
- [ ] Restricted SharePoint Search: check retirement dates, migration and the disable command [S-660], [S-661].
- [ ] Restricted Access Control: verify groups and permissions, external shared-channel access tests independent of RAC, individual OneDrive scope, temporary removal and approved permanent retirement with pre- and post-removal checks [S-659], [S-662], [S-663].
- [ ] Data access governance reports: check report windows, rerun limits and E5 label coverage [S-664], [S-665], [S-666].
- [ ] Site access review: check eligible reports, request limits, completion evidence and any new product deadlines [S-665], [S-602].
- [ ] Site ownership: check the two-owner threshold and recipients in simulation; confirm active enforcement locks only ownerless sites [S-603].
- [ ] Inactive sites: verify the inactivity selector, certification interval, read-only duration, Archive prerequisite and reactivation [S-604].
- [ ] Site attestation: check annual eligibility, three monthly notices, read-only enforcement and unlock [S-605].
- [ ] Block download: check browser restrictions, exclusions and client impact [S-606].
- [ ] Content management assessment: check collection time, report contents and rerun guidance [S-607].
- [ ] SharePoint agent insights: confirm supported reports and prerequisites [S-092], [S-608].
- [ ] Authentication context: check label assignment, extra licensing, root site and client limitations [S-609].
- [ ] DSPM oversharing assessment: check weekly coverage, custom scan timing and export before expiry [S-106].
- [ ] Default link type: verify Specific people in both services and the site scope override [S-613], [S-615], [S-616].
- [ ] Default link permission: verify View, the Microsoft default and site role overrides [S-614], [S-615], [S-616].
- [ ] SharePoint external sharing: confirm authenticated guest invitations, inventory site overrides and retest affected sites for blocked Anyone links [S-613], [S-614], [S-615], [S-616].
- [ ] OneDrive external sharing: confirm the existing-guest limit and SharePoint ceiling [S-613], [S-615].
- [ ] Anyone link expiration: verify neither service permits anonymous links and no expiry value is needed [S-613], [S-615].
- [ ] Guest expiration: verify the 90-day setting, site overrides, extension scope and pre-existing access [S-615], [S-616], [S-617].

## Copilot settings register items

Pages to update: [Copilot settings baseline](../05-security-compliance-responsible-ai/copilot-settings-baseline.md). One item per register row: re-check what it names on Microsoft Learn, then update the row's values, status, and verification date.

- [ ] New or removed entries: compare the Copilot > Settings entries on Microsoft Learn with the register's rows, and add a row for each new entry or retire a removed one [S-486].
- [ ] Copilot Frontier: the path under View all, the default (not stated on Learn on 2026-12-11), the *Specific users and groups* option, the roles that can set it, and the 3-hour propagation [S-223], [S-486].
- [ ] Microsoft Copilot self-service purchases: the path, the Allow default for new products, the trials-only option, the Billing Administrator role through the MSCommerce PowerShell module, and the 72-hour propagation [S-486], [S-580], [S-587].
- [ ] Pin Microsoft Copilot Chat: Copilot Chat is still pinned and can't be unpinned [S-493].
- [ ] Pin the Microsoft Copilot app to the Windows taskbar: the path, the Do not pin default, the scope options (all devices, paid Copilot users, or selected groups), the Intune Administrator role, the Intune-managed Windows 11 requirement, and the 8-hour propagation [S-486], [S-579].
- [ ] Microsoft Copilot in admin centers: the path, the On default with the pre-installed Microsoft 365 Admin agent, whether a group scope is now documented, and the AI Administrator role [S-486], [S-573].
- [ ] Copilot in Bing, Edge, and Windows: the entry is still information only, with no control on this page [S-486].
- [ ] Copilot in Edge: the Edge configuration policy path, and whether #34 has published the value; then replace the deferral with a link [S-486].
- [ ] Copilot pay-as-you-go billing: the Billing & usage path, the Off default, the AI Administrator and Billing Administrator roles, and whether #36 has published the value [S-066], [S-486].
- [ ] Access to usage-based billing experiences: the path under All settings, the request audiences (All users, Specific users and groups, No users), the All users default, AI Administrator authority, the 24-hour propagation, whether the entry now appears on the Learn settings page, and whether #27 has published the value [S-063], [S-486], [S-591].
- [ ] Microsoft Security Copilot: whether the entry still appears and still opens the Security Copilot portal [S-486], [S-555].
- [ ] Agents: verify the Data access path [S-486] and the link to the [Agent 365 settings baseline](../04-governance-operating-model/agent-365-settings.md).
- [ ] AI providers operating as Microsoft subprocessors: the path, the AI Administrator role, and the provider list against the control baseline default settings [S-486].
- [ ] AI providers operating as independent processors: the path, the AI Administrator role, and the provider list against the control baseline default settings [S-486].
- [ ] Web search for Microsoft Copilot and Microsoft Copilot Chat: the Cloud Policy name, the default in commercial tenants, the Office Apps Administrator role, and a documented propagation time [S-230], [S-486].
- [ ] Azure DevOps data in Microsoft 365 Copilot: the path, the default and license (not stated on Learn on 2026-12-11), the users and groups options, the AI Administrator role, and the Limited status [S-486].
- [ ] People Skills in Microsoft Copilot: both paths, the setup default and user opt-out, the AI Administrator and Knowledge Administrator roles, the E3 and E5 inferencing scope, and the 24-hour (72 end to end) propagation [S-486], [S-581], [S-590].
- [ ] Recommendations for Microsoft Copilot licensing: the path, the default (not stated on Learn on 2026-12-11), the AI Administrator role and the license-management permissions needed to view it, and the 72-hour report time [S-157], [S-486].
- [ ] Data security and compliance: the Microsoft Purview shortcuts the entry opens [S-486].
- [ ] Copilot in Power Platform and Dynamics 365: the entry still opens the Power Platform admin center [S-486], [S-557].
- [ ] Copilot image generation: the path, the default (not stated on Learn on 2026-12-11), the AI Administrator role, the supported experiences, and the user license (not stated in the cited guidance on 2026-12-13) [S-486].
- [ ] Screen and camera sharing: the path, the default (not stated on Learn on 2026-12-11), the AI Administrator role, the user license (not stated in the cited guidance on 2026-12-13), and DLP and audit coverage of shared screen and camera content [S-486], [S-582].
- [ ] Advanced package uploads: the path, the default (not stated on Learn on 2026-12-11), the All users, No users, and Specific users or groups options, the AI Administrator role, and the user license (not stated in the cited guidance on 2026-12-13) [S-486], [S-578].
- [ ] Copilot in Teams meetings: the Teams admin center shortcut, and whether the Microsoft default still matches the Teams policy baseline [S-486], [S-633].
- [ ] Copilot custom dictionary: the path, the tenant-only scope, the AI Administrator role, the license, and the 24-hour availability [S-486], [S-583].
- [ ] Copilot diagnostics logs: the path, the one-user-per-submission scope, and whether a role narrower than Global Administrator is documented [S-486], [S-584].
- [ ] Search: the Search & intelligence path, the item insights default, the Search Administrator role and the Global Administrator requirement for item insights, and the 48-hour propagation [S-486], [S-586], [S-588], [S-589].
- [ ] Create (brand kit): the two Cloud Policy names, their defaults (*Restrict brand kit creation* not stated on Learn on 2026-12-11), the one-group-per-policy scope, the Office Apps Administrator role, the user license (not stated in the cited guidance on 2026-12-13), and the organization assets library requirement [S-486], [S-585].
- [ ] Copilot key: the Windows policy and Intune settings catalog path, and whether #34 has published the value [S-486].
- [ ] Create and view Copilot Pages and Copilot Notebooks: the Cloud Policy name, the Enabled default, what *Disabled* stops (creation and Copilot integration, not access to existing items), the Office Apps Administrator role, the licenses (OneDrive for Pages; Microsoft Copilot or Copilot Chat, plus a SharePoint or OneDrive service plan to create notebooks), the propagation times, both storage paths (the user's OneDrive for new items, and the legacy SharePoint Embedded container that Purview and audit name `Loop`), and which retention policy scope Learn says covers each path (the compliance summary names "All SharePoint Sites" and still describes only the legacy container) [S-486], [S-568], [S-575], [S-576], [S-577], [S-592].
- [ ] Enable code previews for AI-generated content in Microsoft Copilot Chat and Copilot Pages: the Cloud Policy name, the Enabled default, the Office Apps Administrator role, the user license (not stated in the cited guidance on 2026-12-13), and the propagation times [S-575].

## Teams policy register items

Pages to update: [Teams policy baseline](../05-security-compliance-responsible-ai/teams-meeting-policy-baseline.md). One item per register row: re-check the setting's path, parameter, Microsoft default, role, license and status, then update the row and its date.

- [ ] Meeting Copilot: the four values, the default, and whether the cmdlet reference lists all four [S-633], [S-693]. Confirm the rollout can still list users and distinguish direct assignments from group assignments [S-705], [S-697].
- [ ] Meeting transcription: whether the organizer and the person who starts it both still need it [S-678], [S-693].
- [ ] Meeting recording: whether the Global policy still has it on by default [S-676], and whether an external participant's compliance recording still ignores it [S-677].
- [ ] Intelligent recap: whether the meeting type controls have reached all tenants, so the interim value can end [S-685], [S-684].
- [ ] Recording, transcript and summary expiry: the 120-day defaults and the event recording exception [S-686], [S-693].
- [ ] Meeting participant agreement: the default, and that it follows the organizer [S-679].
- [ ] Event recording: the two settings and the automatic recording default [S-677], [S-694], and how to read the Global events policy for recovery [S-706].
- [ ] Event transcription: the two settings and their defaults [S-678], [S-694].
- [ ] Calling Copilot: the values and the default, and that group calls follow the calling policy [S-674], [S-695].
- [ ] Call transcription: the default, and that group calls follow the meeting policy [S-675], [S-695].
- [ ] Call recording: whether Learn states a default [S-675], [S-695], whether people in trusted organizations can still record 1:1 calls [S-704], and how to read the Global calling policy for recovery [S-707].
- [ ] Call recording consent: whether it's released, because the two pages conflict [S-675], [S-695].
- [ ] Sensitive meeting template: the lockable options, the license, the supported clients and the Outlook limits [S-680], [S-681], [S-682], [S-683], and how to read and change which policies hide it [S-708], [S-709].
- [ ] Facilitator: preview features, app availability scoping and exclusion lists [S-571], [S-690].
- [ ] AI-generated meeting notes: whether the setting is still tenant-wide [S-571], [S-615].
- [ ] Copilot custom dictionary: the link to the Copilot settings register still covers it [S-486], [S-583].

## Extensibility items

Pages to update: [Extensibility](../06-extensibility/index.md) and its subpages.

- [ ] Work IQ Dev Tools status (generally available versus preview and experimental across Learn pages) [S-129], [S-267], [S-125], [S-164].
- [ ] App manifest (latest 1.30) and declarative agent schema (latest 1.9) versions and limits [S-250], [S-139].
- [ ] Federated Copilot connector write tools versus the Copilot connectors overview's read-only wording [S-164], [S-163].
- [ ] Agent Builder versus "Plugin Builder (formerly Agent Builder)" naming [S-131], [S-258].
- [ ] Tools registry fields (owner and version not documented) and Agent registry fields [S-255], [S-082].
- [ ] MCP server Requests tab (preview) and tool-level control rollout [S-084].
- [ ] Cowork plugin limits (skills and connectors per package, custom skills, upload limits) and unsupported hosts [S-125], [S-258].
- [ ] Microsoft Entra Agent ID scope for declarative and custom-engine agents [S-116].
- [ ] Package update and rollback documentation for manually uploaded plugins [S-268].
- [ ] A tenant control for sharing plugins with specific people; re-decide the user-managed extension stance if it appears [S-126].
- [ ] Agent 365 licensing split for registry, governance, and tool controls [S-081].
- [ ] Agents usage report preview status [S-256].
- [ ] Agents > Settings > Sharing scope (org-wide sharing of Agent Builder agents only) [S-265].
- [ ] Cowork API key authentication for MCP connectors (not available versus `ApiKeyPluginVault` listed) and whether Cowork still needs the MCP tool description file at manifest 1.29 or later [S-125], [S-126], [S-137].
- [ ] `wiqd plugin validate` mode names (`--mode package` versus the older `--mode deep`) [S-135], [S-125].
- [ ] Plugin guidance moving to `/en-us/plugins/` URLs; update register URLs when the old ones stop redirecting [S-135], [S-268].
## Connector configuration items

For each step in the [connector configuration guide](../06-extensibility/connector-configuration-guide.md), compare Microsoft Learn and the connector's deployment page with the admin center. Update the path, role, Microsoft default, North Star rationale, status, verification date and sources when they change.

- [ ] Prerequisites: verify licensing by audience and experience, effective admin roles for synced deployment, federated availability and Cowork plugins, and source privileges.
- [ ] Selection: check gallery support, regional availability, source ownership, sensitivity, oversharing remediation and freshness requirements.
- [ ] Create: verify authentication options, service account ownership and rotation, validation group targeting, staging limits and the Cowork installation audience.
- [ ] Access: confirm source permissions, delete-and-re-create recovery, both "Everyone" approvals and independent evidence of included and excluded items in the index and results.
- [ ] Identity mapping: recheck the default email match, custom formula support and permitted and denied users in the same group.
- [ ] Content and aliases: verify the content property, aliases and exclusions against the approved source scope.
- [ ] Semantic labels: confirm title and URL mappings and the supported author, date and file labels.
- [ ] Schema attributes: review SEARCH, QUERY, RETRIEVE and REFINE against the current classification. Exclude sensitive properties from retrieval.
- [ ] Full crawl: recheck available schedules, daily completion, weekly exception expiry and permission retests after remediation.
- [ ] Incremental crawl: confirm connector support, default frequency and whether permission changes still require a full crawl.
- [ ] Discovery: verify the name and description against current content and use cases, including how to update on-premises descriptions.

## Adoption items

Pages to update: [Adoption and change management](../07-adoption-change/index.md) and its subpages.

- [ ] Microsoft adoption phase models and adoption site URLs [S-151], [S-288], [S-145], [S-149].
- [ ] Copilot Dashboard license thresholds and minimum group size (default 10, at least 5; another Viva Insights page cites five) [S-141], [S-154], [S-155].
- [ ] Report name concealment default and the Usage Summary Reports Reader role; whether concealment affects organizational message usage targeting [S-159], [S-291].
- [ ] Organizational message requirements: custom message licensing, the 28-day "Inactive Copilot users" segment, Windows 11 Enterprise versions, usage targeting for Teams notifications, and the premade usage-report message [S-291], [S-147].
- [ ] Feedback policy names and defaults and their applicability to Copilot Chat and Cowork [S-162].
- [ ] Copilot Academy availability, languages, and the restriction setting [S-279].
- [ ] In-app Copilot onboarding Frontier status and languages [S-148].
- [ ] Viva Pulse pre-built audiences preview [S-143].
- [ ] Frontier enrollment and Frontier-only agent availability [S-223].
- [ ] Champion ratio and time commitment still undocumented by Microsoft [S-152].
- [ ] "Microsoft Copilot" naming on Learn adoption pages [S-147].

## Integration items

Pages to update: [Integration and workflows](../08-integration-workflows/index.md) and its subpages.

- [ ] Work IQ API general availability and the MCP `retrieve` tool status [S-334], [S-336], [S-338].
- [ ] Copilot Retrieval API pay-as-you-go billing, still preview [S-340], [S-341].
- [ ] Federated connector status and processing location [S-164].
- [ ] Synced connector quotas and Multi-Geo behavior [S-332], [S-318].
- [ ] Cowork network endpoints and streaming timeouts [S-312].
- [ ] Multi-Geo and EU Data Boundary scope [S-318], [S-314].
- [ ] Tenant restrictions v2 data-plane protection, still preview [S-319].
- [ ] Check the runbook against the [identity baseline items](#identity-baseline-items) for agent licensing and Cowork targeting. Recheck app-specific personal-account blocking for Copilot (public cloud only) [S-319].
- [ ] API Management MCP server support and the tiers that offer it [S-350].
- [ ] App Service built-in MCP, Container Apps dynamic-sessions MCP, protected resource metadata, and Azure Functions self-hosted MCP servers built with the official MCP SDKs, all preview; Azure Functions MCP extension status [S-354], [S-353], [S-356], [S-401], [S-352].
- [ ] Beta Microsoft Graph APIs: agent identity update, package block, and cost management [S-375], [S-378], [S-380].
- [ ] Message center Planner connector, still preview [S-373].
- [ ] Copilot Managed Runtime status: the register shows preview, the current Learn pages show no preview label [S-077].
- [ ] Administrative-unit-scoped role assignments for service principals and managed identities, including the tenant-wide Directory Readers requirement; managed identity support for Power Automate cloud flows calling Microsoft Graph [S-384], [S-397], [S-398].
- [ ] Multi-agent hand-offs: connected agents and Work IQ agent-to-agent status, Cowork hand-offs, and any hand-off audit record [S-346], [S-335].
- [ ] Agent 365: per-tool MCP control and the Requests tab (both rolling out or preview), Activity metrics coverage of Cowork [S-084], [S-255], [S-382].
- [ ] MCP-specific audit fields and DLP for plugin, MCP, or connector content [S-103], [S-101].
- [ ] Agents SDK production guidance for messaging endpoint token validation [S-393].
- [ ] Flex routing default and its exclusion for Multi-Geo tenants; Claude models entering the EU Data Boundary from December 2026 [S-316], [S-318], [S-238], [S-317].
- [ ] Static egress list and Cowork PowerPlatformInfra ranges, changed with seven days' notice [S-333], [S-312].
- [ ] Developer Program sandbox purchases (instant versus configurable sandboxes) against the section 06 release pipeline statement [S-326], [S-327], [S-270].
- [ ] Global Secure Access and Edge for Business DLP licensing [S-387], [S-233].

## Measurement items

Pages to update: [Measurement and KPIs](../09-measurement-kpis/index.md) and its subpages.

- [ ] Copilot Cost Management API beta status and history depth [S-435].
- [ ] Agents usage report preview status and its Cowork exclusion [S-256].
- [ ] Cowork Value tab and Agent 365 Business Analytics Frontier status [S-180], [S-447].
- [ ] Copilot Dashboard export and Consumption Dashboard export preview status [S-411], [S-429].
- [ ] Cowork coverage in the Copilot Dashboard, Adoption Score, Agent 365 activity, and DSPM AI observability [S-141], [S-402], [S-382], [S-448].
- [ ] Graph audit query v1.0 record types, including `CopilotInteraction` [S-457].
- [ ] Adoption Score maximum (600 versus 700 or 800) [S-402].
- [ ] Business impact report percentile wording and minimum users [S-416].
- [ ] Copilot Dashboard license tiers (1 to 49 and 50 or more) and satisfaction rate requirements [S-141].
- [ ] Agent 365 observability retention of 30 days [S-442].
- [ ] A Copilot-scoped audit query permission, which would end the `AuditLogsQuery.Read.All` exception [S-457].
- [ ] Cowork usage report date-range options, for COS-O period alignment [S-180].
- [ ] A Microsoft Graph API, including beta, for the Copilot Chat, Cowork, or Agents usage reports [S-405], [S-466].
- [ ] Advanced analysis export of the Viva Insights "Cowork task" metric, marked Consumption Dashboard only [S-420].
- [ ] Azure Data Lake delivery of the custom consumption query (only a connection link is documented) and its tables in the Fabric connector [S-428], [S-427].
- [ ] Sensitivity labels in the Microsoft Purview Data Map (preview; Purview data governance retiring) and Fabric label protection on exports [S-479], [S-478].
- [ ] Report name concealment for the Cowork usage report and its CSV export, not documented on the Cowork report page [S-159], [S-180].

## Roadmap and maturity items

Pages to update: [Roadmap and maturity](../10-roadmap-maturity/index.md) and its subpages.

- [ ] Whether admin center User access covers unlicensed Copilot Chat users and pay-as-you-go agents, and whether "No users" stops Agent Builder creation [S-087], [S-265].
- [ ] Whether Standard or Deferred release governs Copilot Chat, agents, or Cowork, and the Targeted release retirement in January 2027 [S-224].
- [ ] Frontier preview terms (no SLA, no HIPAA BAA, ISO 27001, 27002, and 27018 not met) and newly published Frontier agents only for enrolled users [S-223].
- [ ] Agent block propagation time and the audit event for a block [S-024], [S-086].
- [ ] Agent 365 risk view rollout, the risk-count lag, and the license needed for risk signals (E7 or Agent 365) [S-082], [S-081].
- [ ] DSPM naming (the new DSPM, generally available, versus "DSPM for AI (classic)" in capability tables) and a DSPM license matrix [S-491], [S-112].
- [ ] Microsoft adoption phase names (Plan, Implement, Adopt, Manage, Improve versus the Success Kit's four phases) for the section 07 wave mapping [S-494], [S-151].
- [ ] Agentic AI adoption maturity model levels, pillars, and the guidance against a single overall score [S-484], [S-495].
- [ ] Audit (Premium) default retention for Copilot records (180 days without a retention policy) and the 180-day audit search range [S-454], [S-488].
- [ ] Oversharing blueprint structure (three pillars since 2026-11-11) [S-096].
- [ ] Readiness report coverage (Microsoft 365 Copilot only) and government cloud availability [S-157].
- [ ] A group-scoped Conditional Access enforcement report (the insights workbook filters by user) [S-465], [S-490].
- [ ] Registry export format (CSV versus Excel) and retention of Agent 365 registry and risk data [S-082].
- [ ] Researcher and Analyst controls: outside agent settings [S-083] versus blocked like agents [S-086].
- [ ] Which registry agent types carry a Microsoft Entra agent identity [S-246], [S-374].
- [ ] End date of Copilot Chat unpinning (two January 2026 dates on one page) [S-493].

## Continuous evaluation items

Pages to update: [Continuous evaluation and improvement](../11-continuous-evaluation/index.md) and its subpages.

- [ ] Message center notice: at least 30 days' notice only when admins must act versus launch-day announcements; Roadmap and Message center status words (In development, Rolling out, Launched versus Scheduled, Rolling out, Launched) [S-222], [S-497], [S-487].
- [ ] A documented mapping from roadmap ids to Message center posts, and a documented public REST API for the Microsoft Copilot Roadmap (RSS and the release communications MCP server exist) [S-501], [S-498].
- [ ] A Copilot-, Cowork-, or agent-specific service health page, and a Copilot-specific retirement notice period [S-507], [S-502].
- [ ] Whether release preferences (Standard or Deferred release) cover Copilot Chat, agents, or Cowork, and the Targeted release retirement [S-224], [S-499], [S-500].
- [ ] Whether new Cowork models are on by default and whether they join customized model templates automatically [S-063], [S-317].
- [ ] Defaults of Agent and plugin access for newly published Microsoft-built agents and tools [S-087], [S-255].
- [ ] Claude defaults in the EU, EFTA, and UK after 9 December 2026, the apps-only option, and Cowork models in the EU Data Boundary [S-231], [S-238], [S-317].
- [ ] Scope of model settings: the Anthropic setting scoped to users or groups versus tenant-wide model settings, and model templates per spending policy [S-006], [S-045], [S-063].
- [ ] Claude versions on the Cowork application card versus the Cowork models page [S-119], [S-317].
- [ ] An admin control to choose or pin a model or version in Microsoft 365 Copilot or Copilot Chat; AI subprocessor notice terms [S-504], [S-503].
- [ ] Foundry model lifecycle and retirement notice periods, deployment types, and version upgrade notice [S-516], [S-517], [S-519].
- [ ] Evaluations CLI status (v2 preview, v1), default evaluators and threshold, and tool-call evaluators; evaluation tooling for Cowork skills, Copilot connectors, and standalone API or MCP plugins [S-509], [S-508].
- [ ] Foundry continuous and scheduled evaluation scope (Foundry agents and external agents), and GitHub Actions and Azure DevOps evaluation status [S-511], [S-512].
- [ ] AI Red Teaming Agent status and regions, and a recommended red-teaming cadence [S-513], [S-514].
- [ ] An Accessibility Conformance Report for Copilot Cowork, and accessibility testing guidance for customer-built agents [S-520].
- [ ] A generally available programmatic API or scheduled export for Copilot Credits by user, group, policy, or service, and webhook delivery of spending policy alerts [S-380], [S-065].
- [ ] Copilot usage user detail API and Package Management API status (beta banner with v1.0 URLs) [S-406], [S-445].
- [ ] `CopilotInteraction` in the v1.0 audit log query record-type enum, and the audit query permissions [S-457].
- [ ] A Copilot-inactivity trigger for lifecycle workflows [S-521].
- [ ] Sentinel analytics rule templates for Copilot, prompt injection detection in DSPM for AI, and a Graph API for Agent 365 risk signals [S-528], [S-531], [S-082].
- [ ] Defender detection of threats to AI agents (preview) and the licensing of Defender real-time protection for AI agents [S-526], [S-227], [S-081].
- [ ] Insider Risk Management "Risky AI usage" template label versus its preview indicators [S-225], [S-452].
- [ ] Currency of the Microsoft Entra what's-new page (newest section June 2026 on 2026-11-24) and an Agent 365 what's-new page on Microsoft Learn [S-505], [S-506].
- [ ] Frontier enrollment license statements: no Copilot license needed for enrollment versus the Agent 365 Frontier page [S-223], [S-533].
- [ ] Foundry model retirement notice recipients: subscription owners versus owners and contributors [S-516], [S-519].
- [ ] An API to create organizational messages or read their results (only a manual CSV export is documented) [S-291].
- [ ] Microsoft Sentinel Microsoft Copilot connector status (no preview label on Microsoft Learn) [S-528].
- [ ] DLP for Copilot licensing: E5 for restricting Copilot from processing files and emails, DLP for prompts for all users [S-236].

## Target architecture items

Pages to update: [Target architecture](../02-target-architecture/index.md) and its subpages, and the root [README](../../README.md) (component names). These items re-check the building block statuses and quality attributes under the [section 11 process and currency](../11-continuous-evaluation/process-and-currency.md).

- [ ] Building block statuses in the [catalog](../02-target-architecture/logical-architecture.md): the preview or Frontier parts of Champions and Frontier subset, Pay-as-you-go billing, Cowork plugins and skills, Extension types, Publishing and catalog, Testing and test packs, Copilot connectors, Custom integration components, Identity and access, Managed devices, Data protection, Threat protection and incident response, Copilot settings and release preferences, Usage reports and Copilot Dashboard, Agent 365 observability, Measurement data foundation, and KPIs and reporting views; the extra plans of Pay-as-you-go billing, Cowork tasks with approval, Custom-engine agents and approved models, Custom integration components, Managed devices, and Threat protection and incident response; and the status column of every other building block.
- [ ] SLA scope: only Microsoft 365 Copilot has a financially backed SLA, and the SLA still says "Microsoft 365 Copilot app" [S-534].
- [ ] Documented service limits: declarative agent instructions (8,000 characters), plugin output truncation, Cowork messages, custom skills, and scheduled prompts, connector quotas, Retrieval API requests, Agent 365 tags, and agent identity quotas in Microsoft Entra [S-139], [S-537], [S-538], [S-540], [S-340], [S-087], [S-551].
- [ ] Service health and continuity: incidents and post-incident reports in Service health, planned maintenance in Message center, Microsoft 365 resilience guidance, Copilot calling other regions under high load, and Copilot-specific recovery objectives (not documented by Microsoft on 2026-11-26) [S-535], [S-536], [S-022].
- [ ] Resilience of organization-hosted parts: the transport requirements for remote MCP servers used by Cowork and the reliability guidance of the Azure services that host custom integration components [S-125], [S-364].
- [ ] Microsoft-connected services, their processor roles, and EU Data Boundary dates: Anthropic models (starting December 2026 versus by the end of 2026), OpenAI-operated models, SpaceXAI models for Cowork, and web search grounding, including where Bing processes queries [S-231], [S-238], [S-549], [S-550], [S-230].
- [ ] Agent 365 Shadow AI status and licensing, and the status of third-party agent observability in Agent 365 [S-544], [S-081].
- [ ] The unified Copilot app on Windows and the Copilot Cowork surfaces (web, Windows and macOS desktop, iOS, and Android) [S-541], [S-539].
- [ ] Icons and logos ([icon register](./icon-register.md)):
  - Microsoft products still shown by logo or glyph: Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, and Work IQ (Copilot logo); Microsoft Purview, Microsoft Defender XDR, Microsoft Defender for Cloud Apps, Microsoft Defender for Office 365, Microsoft Graph, Microsoft Teams, Outlook, SharePoint, OneDrive, Microsoft Edge, Viva Engage, Viva Insights, Viva Pulse, Viva Learning, People Skills, the Microsoft 365 admin center, the Microsoft 365 Apps admin center, and Microsoft Security Copilot (glyphs). Re-check the official icon sets and Microsoft Learn logos, and switch to an official icon when one is published; for Microsoft 365 Copilot, also replace the Copilot logo in the README banner.
  - Re-check the logo exceptions DR-140 (expires 2027-11-28) and DR-142 (expires 2027-11-30), their sources, and the vendors' guidelines; re-check SpaceXAI's brand and its name in Microsoft Learn, and switch to its logo once they match.
  - Note whether Anthropic or GitHub now allow their logos in documentation.
  - Check that Fluent UI System Icons still publishes the color style used.

  Sources: [S-002], [S-005], [S-073], [S-558], [S-559], [S-561], [S-562], [S-563], [S-564].
- [ ] Product naming on Microsoft Learn: "Microsoft Copilot" and "Microsoft Copilot Chat" versus the glossary names [S-020].

## Vision and scope items

Pages to update: [Vision and scope](../01-vision-and-scope/index.md) and the root [README](../../README.md).

- [ ] Cowork availability by account type: work or school generally available, personal accounts in preview [S-021].
- [ ] Copilot in GCC, GCC High, and DoD, and Cowork in government clouds (GCC labeled Frontier although Frontier isn't available in government clouds; GCC High and DoD not documented) [S-023], [S-553], [S-224].
- [ ] The Work Trend Index figures in the case for change and their date; replace them when a newer edition is published [S-554].
- [ ] The names of the out-of-scope Copilot-branded products [S-555], [S-556], [S-557].
- [ ] Microsoft Agent 365 availability and Microsoft 365 E7 contents for the license assumption [S-024], [S-069].

## Engineering projects items

Pages to update: [Engineering projects](./engineering-projects.md). These items re-check the portfolio's Copilot and Cowork claims and its open items each quarter.

- [ ] Preview claims and their dates: the Evaluations CLI in the evaluation harness (verified 2026-11-24) [S-509], Facilitator's Planner tracking and PowerPoint creation (verified 2026-12-24) [S-571], the beta Copilot Cost Management API, agent identity disable, and package block (verified 2026-11-20 and 2026-11-24) [S-435], [S-375], [S-378], and the Copilot usage user detail report and the Package Management API, treated as beta (verified 2026-11-24) [S-406], [S-445]. Update each date, and drop the fallback once the capability is generally available.
- [ ] Planned claims: every step marked planned is still announced, released, slipped, or withdrawn on the Microsoft Copilot Roadmap [S-487]; switch to the released capability, or to the fallback if it slipped or was withdrawn.
- [ ] Microsoft product gaps: each row is still open, or closed by a Microsoft change; remove a closed gap and update the affected projects' steps.
- [ ] Acknowledged items still marked "relevance to be judged": the page owner judges each as relevant or not relevant.
- [ ] Renames: Copilot Notebooks to Copilot Workspaces [S-568], and Copilot Chat scheduled prompts to Copilot Chat scheduled tasks [S-572]; update the page once Microsoft completes them.

## How to revalidate

1. Open the [source register](./source-register.md) and re-check sources in the order above.
2. Update the Retrieved date and Status of each source you re-check.
3. Update affected section pages, including their Known limitations and status blocks and `last-reviewed` dates.
4. Record any divergence from earlier statements as a decision record in the [decision log](./decision-log.md).
5. Run `pwsh -File tools/validate-docs.ps1`.
