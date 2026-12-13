# Research: Copilot Settings Baseline

Phase 0 of the plan. All facts were checked on Microsoft Learn (and one Microsoft Support page) on 2026-12-11. Page dates are the Learn `updated_at` dates.

## R1. How to record a Microsoft default that current Learn doesn't state

- **Decision**: Record "Not stated on Learn (2026-12-11)" in the Microsoft default column, and make the row's verification step note the tenant's observed state at Foundation. Cite only current Microsoft Learn or Microsoft Support pages.
- **Rationale**: The anchor page ([S-486], updated 2026-11-04) no longer states defaults. Several defaults (Frontier "no access", Azure DevOps data "All users", licensing recommendations "enabled", Vision "on") appear only on the superseded page `microsoft-365-copilot-page` (last updated 2026-10-15), which now redirects to the anchor. The constitution requires current official documentation. The North Star value in every row is explicit, so an operator applies it whatever the default is.
- **Alternatives considered**: Cite the archived page (rejected: superseded, not current documentation); omit the column (rejected: FR-003 requires it).

## R2. Verified facts per setting

| Setting | Facts used in the row | Sources |
|---|---|---|
| Copilot Frontier | Copilot > Settings > View all > Copilot Frontier; toggle *Turn on Frontier*, then All users or Specific users and groups; roles AI Administrator, Security Administrator, or Office Apps Administrator; enrollment needs no Copilot license, but Frontier features for Copilot do; up to three hours to apply; Frontier features aren't covered by ISO 27001, 27002, or 27018 or the HIPAA BAA. Page 2026-11-17. | [S-223] |
| Microsoft Copilot self-service purchases | Options Allow, Allow trials only, Do not allow (anchor wording); new products allow self-service purchase by default; up to 72 hours to apply; commerce pages name Global Administrator, and Learn names no Copilot-specific role. Page 2026-06-16. | [S-486], new |
| Pin Microsoft Copilot Chat | Pinned and can't be unpinned. | [S-493] |
| Pin Microsoft Copilot to the Windows taskbar | Copilot > Settings > View all; off by default; options Pin for all devices, for all users with a paid Copilot license, for selected groups, or Do not pin; Intune-managed Windows 11 devices only; Intune Administrator; up to eight hours on Windows 11; the Copilot app must be installed. Page 2026-12-08. | new |
| Microsoft Copilot in admin centers | The Microsoft 365 Admin agent is pre-installed for all admins, needs no extra license, follows Entra roles, and asks for confirmation before every write. The setting has no documented group scope; the agent itself can be blocked or scoped in Agents > Registry. Page 2026-11-03. | [S-486], [S-573] |
| Azure DevOps data in Microsoft 365 Copilot | Copilot > Settings > All settings; choose which users; review the data-sharing information before enabling; default not stated on current Learn; role and propagation not stated. | [S-486] |
| People Skills in Microsoft Copilot | Settings > Viva > Data management > People Skills; needs setup; after setup, user experiences and AI inferencing are on with user opt-out; scope tenant, group, or user (most restrictive wins); AI Administrator or Knowledge Administrator; up to 24 hours, end to end up to 72 hours; turning user experiences off permanently deletes historical user-level data; sharing with Viva Insights is a separate checkbox. Pages 2026-11-19. | new |
| Recommendations for Microsoft Copilot licensing | Copilot > Settings > Data access; viewing needs license-management permissions; report on the Readiness tab, up to 72 hours latency, not for evaluating employee performance; default not stated on current Learn. | [S-486], [S-157] |
| Copilot image generation | Copilot > Settings > Copilot actions; allow or prevent supported image-generation experiences; default, scope, and role not stated. | [S-486] |
| Screen and camera sharing (Vision) | Copilot > Settings > Copilot actions; turning it off doesn't turn off voice; audio and video kept 48 hours for feedback, transcripts stored like text conversations; no Learn statement on DLP, audit, retention, or eDiscovery coverage of Vision images or audio; default not stated on current Learn. | [S-486], new |
| Advanced package uploads | Copilot > Settings > All settings; All users, No users, or Specific users or groups; AI Administrator; applies only to user-uploaded packages with actions or an MCP server; default not stated. Page 2026-12-08. | new |
| Copilot custom dictionary | Other settings; AI Administrator; tenant only; up to 24 hours; one dictionary per language, up to 1,000 terms; must not contain confidential or personal data; meetings organized by Copilot-licensed users. Page 2026-08-18. | new |
| Copilot diagnostics logs | Other settings; submits prompts, responses, content samples, and logs for a named user and temporarily overrides user feedback policies; Learn's steps name Global Administrator. Page 2026-11-16. | [S-486], new |
| Copilot Pages and Copilot Notebooks | Cloud Policy *Create and view Copilot Pages and Copilot Notebooks*, Enabled by default, group-scopable, up to 90 minutes (24 hours if no policy existed); Office Apps admin for Cloud Policy. Purview: eDiscovery, retention (All SharePoint Sites), DLP, and audit supported; sensitivity labels for Pages only; no information barriers. Storage: OneDrive for content created from November 2025; earlier content stays in a SharePoint Embedded container shown as `Loop`. Pages 2026-09-10 and 2026-11-14. | new |
| Code previews (Cloud Policy) | *Enable code previews for AI-generated content in Microsoft Copilot Chat and Copilot Pages*, Enabled by default, group-scopable; Disabled stops code previews and lightweight apps. Learn has no Purview or storage statement for code previews. | new |
| Create brand kit | Two Cloud Policies: *Elevated role for Brand Managers* (default Not configured) and *Restrict brand kit creation* (mail-enabled security group; default not stated); up to 24 hours; needs an organization assets library. Page 2026-11-04. | new |
| Search (Copilot app) | Microsoft Search under Settings > Search & intelligence; item insights are on by default, set for the organization or a group, need Global Administrator, and take up to 48 hours. | new |
| Web search for Microsoft Copilot and Copilot Chat | Cloud Policy *Allow web search in Copilot*, users or groups; three options; not configured means available unless optional connected experiences are disabled; Office Apps admin; propagation not stated for this policy. Page 2026-11-19. | [S-230], [S-486] |
| Copilot in Bing, Edge, and Windows | Information only; the settings page isn't where it's configured. | [S-486] |

**Entry re-check (T001, 2026-12-11).** [S-486] (updated 2026-11-04) was compared entry by entry against the rows in [contracts/register-page.md](./contracts/register-page.md):

- **Missing entries**: none. Every entry in the four categories, the *View all* entries, and the Microsoft Copilot app experience controls has a row. The app's *Chat* and *Agents* controls point to *Pin Microsoft Copilot Chat* and the Data access *Agents* entry, so they add no rows. *Access to usage-based billing experiences* is still not on the page.
- **Category corrections**: *Copilot in Power Platform and Dynamics 365* is under Data access, and *Copilot in Teams meetings* is under Copilot actions. *Microsoft Security Copilot* is a note under the User access table, shown only if its entry appears. The three rows stay in T009; only their Category field changes.
- **Exact names (FR-003)**: *Pin the Microsoft Copilot app to the Windows taskbar* and *Web search for Microsoft Copilot and Microsoft Copilot Chat*. The register uses these names. T007 and T008 keep their shorter labels, which name the same rows.
- **Name variant**: [S-584] calls the setting *Copilot diagnostic logs*; the register uses the anchor's name, *Copilot diagnostics logs*.
- **Path note**: [S-486] gives no path for *Advanced package uploads* and links to S-578, which gives the path.

## R3. Value changes against the adopted values

- **Decision**: No adopted North Star value changes (FR-009). Research adds realization details, which the rows record:
  - Frontier: "Specific users and groups" with `<frontier-subset>` (the section 07 Frontier subset); regulated business units stay out while Frontier lacks ISO and HIPAA BAA coverage (deviation note).
    - Review decision (2026-12-13, @marvinbuss, PR #39): Frontier stays Off at Foundation and opens for `<frontier-subset>` from Controlled pilot, the stage `docs/10-roadmap-maturity/capabilities-and-controls.md` already sets. The adopted value (the subset only) is unchanged; the stage follows the existing section 10 default, which the register must not change (FR-016). The row's class is Off until evaluated, and both diagrams show it.
  - Taskbar pin: "Pin for all devices" at the section 07 Copilot Chat launch; role Intune Administrator, not AI Administrator.
  - Self-service purchases: "Do not allow". Role (T001): Billing Administrator, through the MSCommerce PowerShell module, where Global or Billing Administrator can change product policies [S-587]. Global Administrator is needed for the documented *Settings > Org settings > Self-service trials and purchases* UI [S-580]. Learn doesn't name a role for the Copilot > Settings shortcut, so Foundation verification uses the documented MSCommerce path.
  - Diagnostics logs: Global Administrator (T001). No narrower role is documented: the only steps, in [S-584], sign in as a Global Admin, and neither [S-486] nor the feedback policy page names a role for this setting. The Role cell gives that reason.
  - People Skills: keep setup incomplete in a new tenant. If already configured, enforce "Off" through user experiences and AI inferencing at the organization level [S-581]; turning user experiences off deletes historical user-level data.
  - Brand kit: both Cloud Policies set to `<brand-managers>`.
  - Search (T001): Search Administrator for the Microsoft Search settings under *Settings > Search & intelligence* [S-588]. Global Administrator only for item insights, which Learn says requires it [S-589]. The row is Linked elsewhere, and its Role cell names both roles with that reason.
  - Admin agent: the clarified value stays tenant-wide on the setting. Scoping the agent in Agents > Registry belongs to the Agent 365 settings baseline (#24), so the row links there for it.
- **Rationale**: Each fact refines how the value is applied; none contradicts the value or its reason.
- **Accepted** (analyze Q4): the refinements stand. T001 also looks for a narrower documented role wherever a row names Global Administrator (self-service purchases, diagnostics logs, Search), and records Global Administrator only where Learn requires it, with the reason in the Role cell.
- **Alternatives considered**: Scoping the Admin agent through the registry in this register (rejected: one home per topic; #24 owns registry settings).

## R4. Open items for analyze (resolved in analyze pass 1)

1. **No value class for a deliberate Off.** The five classes from clarify (On, Scoped to groups, Off until evaluated, Fixed by Microsoft, Linked elsewhere) have no tag for a decided, permanent Off: *self-service purchases: Do not allow* and *diagnostics logs: no standing submissions*. **Resolved** (analyze Q1): a sixth class, Off (decided), with a flag marker and the tag "Off". People Skills stays Off until evaluated, held Off until the section 09 privacy review approves a deviation.
2. **Code previews coverage.** The adopted value is "on once Purview coverage is verified", but Learn has no coverage statement for code previews, so the check can only be a tenant test. **Resolved** (analyze Q2): the rules subsection defines one coverage test (data-model.md Coverage test), run in Foundation.
3. **Vision coverage.** Learn has no DLP or audit statement for Vision images and audio, so the section 11 evaluation must test coverage in the tenant; until it passes, the value stays Off. **Resolved** (analyze Q2): the same coverage test runs inside the section 11 evaluation; a failure keeps the row Off and goes to Known limitations.
4. **Pages storage.** Learn pages disagree (OneDrive from November 2025 versus SharePoint Embedded). The row uses the newer storage page and records the difference as a known limitation.

## R5. New sources

| Id | Title | URL |
|---|---|---|
| S-575 | Admin configuration for Copilot Pages and Copilot Notebooks | https://learn.microsoft.com/en-us/microsoft-365/loop/cpcn-admin-configuration |
| S-576 | Compliance summary for Copilot Pages and Copilot Notebooks | https://learn.microsoft.com/en-us/microsoft-365/loop/cpcn-compliance-summary |
| S-577 | Storage for Copilot Pages and Copilot Notebooks | https://learn.microsoft.com/en-us/microsoft-365/loop/cpcn-storage |
| S-578 | Configure advanced package uploads | https://learn.microsoft.com/en-us/copilot/manage/configure-copilot-advanced-package-uploads |
| S-579 | Pin Microsoft Copilot to the Windows taskbar | https://learn.microsoft.com/en-us/copilot/implement/pin-copilot-taskbar |
| S-580 | Self-service purchase FAQ | https://learn.microsoft.com/en-us/microsoft-365/commerce/subscriptions/self-service-purchase-faq |
| S-581 | People Skills sharing and inferencing controls | https://learn.microsoft.com/en-us/copilot/manage/people-skills-sharing-inferencing-controls |
| S-582 | How Vision in Microsoft 365 Copilot works | https://support.microsoft.com/microsoft-365-copilot/how-vision-microsoft-365-works |
| S-583 | Copilot custom dictionary | https://learn.microsoft.com/en-us/microsoftteams/copilot-custom-dictionary |
| S-584 | Enable feedback for declarative agents (diagnostics logs) | https://learn.microsoft.com/en-us/plugins/declarative-agent-enable-feedback |
| S-585 | Configure brand kit governance and organizational assets | https://learn.microsoft.com/en-us/copilot/implement/configure-brand-kit-governance-organizational-assets |
| S-586 | Item insights overview | https://learn.microsoft.com/en-us/graph/item-insights-overview |
| S-587 | Use AllowSelfServicePurchase for the MSCommerce PowerShell module | https://learn.microsoft.com/en-us/microsoft-365/commerce/subscriptions/allowselfservicepurchase-powershell |
| S-588 | Set up Microsoft Search | https://learn.microsoft.com/en-us/microsoftsearch/setup-microsoft-search |
| S-589 | Customize item insights privacy in Microsoft Graph | https://learn.microsoft.com/en-us/graph/insights-customize-item-insights-privacy |
| S-590 | Set Up People Skills for Your Organization | https://learn.microsoft.com/en-us/copilot/manage/people-skills-setup |

T001 added S-587 to S-589 for the role results in R3. T004 adds them to the source register with the rest of this table. T004 added S-590: the People Skills setup role (AI Administrator or Knowledge Administrator) in R2 is stated on the setup page, not on [S-581]. T004 also used the current page titles, which differ from the short titles above for most rows.

Reused and re-verified: [S-486] (note updated to cover the Copilot actions and Other settings lists), [S-157], [S-162], [S-223], [S-230], [S-493], [S-573]. The implementer re-checks titles against the pages when adding rows.

Added in review (2026-12-13, PR #39): [S-591] *Access requests to usage-based billing experiences* (https://learn.microsoft.com/en-us/copilot/implement/request-access-usage-based-billing-experiences), the dedicated article for the request setting that [S-486] doesn't list. [S-592] *Requirements for Copilot Pages and Copilot Notebooks* (https://learn.microsoft.com/en-us/microsoft-365/loop/cpcn-requirements), the Pages and Notebooks licenses; [S-568] now also backs the notebook-creation service plan. The other License cells that said "Per supported experience" now say "Not stated in the cited Microsoft guidance (2026-12-13)" after a check of their cited articles.

## R6. Validator checks for the register

- **Decision**: Add R1 to R7 to `tools/validate-docs.ps1` in a block named for this spec, reading the page's two register tables and the revalidation checklist ([contracts/validator-register-checks.md](./contracts/validator-register-checks.md)).
- **Rationale**: Constitution D3 requires mechanical acceptance criteria (FR-003, FR-004, FR-011, FR-014, SC-002 to SC-004) to be validator rules written with the content. `specs/015-engineering-projects` set the precedent of a spec-named block.
- **Alternatives considered**: Review checks only (rejected: D3); a generic table schema engine (rejected: D7 simplicity).

## R7. Diagrams and icons

- **Decision**: D-05-21 is inline Mermaid with node shapes per value class plus a text tag. D-05-22 is a `.drawio.svg` with the Microsoft 365 admin center icon for Copilot > Settings, category boundary boxes, and the handoff services on the right, each with its icon-register icon. New icon rows only for services without one (for example Microsoft Search, Viva People Skills, the Microsoft 365 Apps admin center, Microsoft Security Copilot, Power Platform admin center), using Fluent UI System Icons [S-559] where no product icon exists.
- **Rationale**: Clarify fixed the settings map; the icon register rules fix the icon order. Icons are downloaded locally from the official sets and never committed.
- **Alternatives considered**: One diagram per category (rejected: two diagram tiers per page, and one map reads faster).
- **Local icons (T002, 2026-12-11)**: downloaded into the ignored `docs/assets/icons/`:
  - `window_settings_20_filled.svg`, `people_chat_48_color.svg`, `globe_desktop_24_filled.svg`, and `shield_task_48_filled.svg`, plus the full glyph set, from the npm package `@fluentui/svg-icons` 1.1.347 [S-559].
  - `10329-icon-service-Intune.svg` from `Azure_Public_Service_Icons_V25.zip` [S-005].
  - `PowerPlatform_scalable.svg` from `Power-Platform-icons-scalable.zip` [S-073].

  Each fresh clone, including every cloud agent session, has to download them again before it draws D-05-22.

## R8. Engineering projects page

- **Decision**: Affected. Add one row to *Engineering projects: acknowledged items* for the manual gate comparison of tenant settings with the register, relevance to be judged.
- **Rationale**: `docs/contributing.md` requires the pull request to state the effect of new known limitations and manual procedures, and to update the page when affected.
- **Alternatives considered**: A new project entry (rejected for now: the page owner decides whether the gap needs a project; acknowledged items exist for this).
