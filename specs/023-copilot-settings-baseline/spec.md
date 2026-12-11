# Feature Specification: Copilot Settings Baseline

**Feature Branch**: `copilot/feature-copilot-settings-baseline`

**Created**: 2026-12-11

**Status**: Draft

**Issue**: #23

**Input**: User description: "Issue #23: [Feature]: Copilot settings baseline for the Microsoft 365 admin center (Copilot > Settings). One settings register for Copilot > Settings: for each setting the exact name and path, the Microsoft default, the North Star value for each maturity stage, the scope, the least-privileged role, the license, the status, and the source, with exactly one opinionated recommended value per setting, its reason, trade-off, and deviation rule."

## Context

Section 02 lists *Copilot settings and release preferences* as a building block of the control plane ([logical architecture](../../docs/02-target-architecture/logical-architecture.md)), and the section 02 dependency table only says these settings are "reviewed" at Foundation. No page tells a platform owner which settings exist under **Copilot > Settings** in the Microsoft 365 admin center, which value to choose, for whom, and why. The North Star sets defaults today for only a few of them (web search grounding, AI providers, Cowork browsing, in-product feedback) in the [control baseline default settings](../../docs/05-security-compliance-responsible-ai/control-baseline.md). Constitution principle I doesn't accept a design that stays conceptual without stating how it's realized at scale.

### Facts checked during specify (Microsoft Learn, 2026-12-11)

| Fact | Finding | Source |
|---|---|---|
| Settings page structure | Copilot > Settings has four categories: **User access**, **Data access**, **Copilot actions**, and **Other settings**, plus **View all** / **All settings**. Some entries configure the setting there; others link to another service. Which settings appear depends on licenses, tenant, location, and rollout state. Page updated 2026-11-04. | [S-486] |
| Settings the issue didn't list | Learn also lists: *Copilot in Bing, Edge, and Windows* (information only), *Copilot in Edge* (link to Edge configuration policies), *Copilot pay-as-you-go billing* (link to Billing & usage), *Copilot in Power Platform and Dynamics 365* (link to the Power Platform admin center), *Data security and compliance* (link to the Purview portal), a *Microsoft Security Copilot* entry (opens a separate portal), and, for the Copilot app experience, *Search* (Search & intelligence), *Create* brand kit (Cloud Policy), and the *Copilot key* (Windows policy or Intune). Learn doesn't list a "usage-based billing" entry on this page. | [S-486] |
| Roles | The AI Administrator role manages Copilot settings; Global Reader can view but not change them; linked services need their own role (for example, Office Apps admin for Cloud Policy). | [S-486] |
| Advanced package uploads | Path: Copilot > Settings > All settings > Advanced package uploads. Options: All users, No users, Specific users or groups. Applies only to user-uploaded packages that contain a declarative agent with actions or an MCP server; basic packages stay allowed. Role: AI Administrator. The page doesn't state the Microsoft default. Page updated 2026-12-08. | new source |
| Microsoft 365 Admin agent | Pre-installed in Copilot Chat for all Microsoft 365 admins with no extra license; actions follow the admin's Microsoft Entra roles; every write or execute action needs explicit admin confirmation. The setting is *Microsoft Copilot in admin centers* (User access). Learn doesn't say whether the setting can be scoped to groups. The Microsoft default is therefore effectively on for admins. | [S-486], [S-573] |
| Copilot Pages and Copilot Notebooks | Cloud Policy *Create and view Copilot Pages and Copilot Notebooks*, default Enabled; a second Cloud Policy *Enable code previews for AI-generated content in Microsoft Copilot Chat and Copilot Pages*, default Enabled. Both can be scoped to groups. Content is stored in a user-owned SharePoint Embedded container that Purview and audit show under the application name `Loop`. Page updated 2026-09-10. | new source |
| Pin Copilot Chat | Pinned by default and can't be unpinned. | [S-493] |
| Still to verify in plan research | The Microsoft defaults for image generation, screen and camera sharing, Azure DevOps data, People Skills, and licensing recommendations; whether DLP and audit cover Vision screen content; Purview label and retention coverage for Pages and Notebooks; propagation times. | — |

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Configure a new tenant from one register (Priority: P1)

A platform owner (acting with the AI Administrator role) opens one page and configures every Copilot > Settings entry for a new tenant. For each setting the page shows the setting name as the admin center shows it, where to change it, the Microsoft default, and the one North Star value for the tenant's current maturity stage, with the reason, the trade-off, and when to deviate.

**Why this priority**: This is the core gap. Without it, Foundation's "Copilot settings and release preferences reviewed" has nothing to review against, and every tenant re-derives the same decisions.

**Independent Test**: Take the register and, for each row, confirm that a reader can name the path, the role, and the single value to apply at Foundation without opening another North Star page.

**Acceptance Scenarios**:

1. **Given** a tenant at Foundation, **When** the platform owner reads any register row, **Then** the row states exactly one North Star value for Foundation, not a list of options.
2. **Given** a setting that links to another service (for example, web search in Cloud Policy), **When** the platform owner reads its row, **Then** the row names the service, the policy name, and the role that service needs.
3. **Given** a setting that adds a data flow or provider (for example, Azure DevOps data or People Skills), **When** the platform owner reads its row, **Then** the value is "off until evaluated" or a recorded decision.

---

### User Story 2 - Check a tenant at each gate review (Priority: P2)

A security and compliance reviewer compares a tenant's current settings with the register at each stage gate and records any drift.

**Why this priority**: Gate reviews need evidence; a register without a verification step can't produce it.

**Independent Test**: For each row, confirm there's a verification step (where the applied value shows, and the propagation time where Learn documents one) and a rollback note, and that the gate review evidence pack can reference the register.

**Acceptance Scenarios**:

1. **Given** a gate review, **When** the reviewer checks a setting, **Then** the row says where the applied value shows and how long it takes to apply, or that Learn doesn't document a propagation time.
2. **Given** drift from the North Star value, **When** the reviewer records it, **Then** the register says whether the deviation needs an AI council decision or a platform owner decision, and the rollback step.

---

### User Story 3 - See which defaults are adjustable and who decides (Priority: P3)

The AI council sees which settings are adjustable North Star defaults, who may change each one, and under which condition.

**Why this priority**: The control baseline rule (the AI council decides, for a documented reason) has to extend to every setting, not only the four it covers today.

**Independent Test**: For each row, confirm that the deviation condition and the approver (AI council or platform owner) are stated in one line.

**Acceptance Scenarios**:

1. **Given** a business unit asks to deviate from a setting, **When** the AI council reads the row, **Then** it finds the condition under which deviation is acceptable and who approves it.
2. **Given** a setting that already has a North Star default in the control baseline, **When** a reader looks for it in the register, **Then** the register links to the control baseline instead of restating the value.

---

### Edge Cases

- A setting doesn't appear in a tenant because of license, location, or rollout state: the row's status and verification date tell the reader it may be missing, and the setting is on the revalidation checklist.
- Microsoft enforces a value (for example, Pin Copilot Chat can't be unpinned): the row records it as fixed behavior, not a decision.
- A setting is only a shortcut to another admin center that another feature owns (Teams meetings, Edge, pay-as-you-go billing, agents): the row links to that home and doesn't set a value.
- A setting isn't configurable per group: the North Star value is tenant-wide and says so.
- Microsoft renames or moves a setting: the verification date and the revalidation checklist entry catch it at the next quarterly review.
- A business unit is regulated: the row's deviation condition says whether the regulated business unit pattern in the control baseline applies.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The North Star MUST have one settings register page for Copilot > Settings in the Microsoft 365 admin center, in the home section [NEEDS CLARIFICATION: which section owns the register: a new page in section 05 next to the control baseline (as the issue proposes), or section 08 tenant and environments?].
- **FR-002**: The register MUST list every setting that Microsoft Learn documents under Copilot > Settings (User access, Data access, Copilot actions, Other settings) on the verification date, plus the Cloud Policy settings it links to for web search and for Copilot Pages and Copilot Notebooks [NEEDS CLARIFICATION: which of the entries Learn lists beyond the issue's table are in scope as register rows: information-only and link-only entries (Copilot in Bing, Edge, and Windows; Copilot in Edge; Copilot pay-as-you-go billing; Copilot in Power Platform and Dynamics 365; Data security and compliance; Microsoft Security Copilot) and Copilot app experience controls (Search, Create brand kit, Copilot key, code previews)?].
- **FR-003**: Each row MUST give: the setting name as the admin center shows it; its path or policy name; its scope (tenant, or users and groups); the Microsoft default; the North Star value for Foundation, Controlled pilot, Production, and Scale; the least-privileged role (AI Administrator, or another role only where Learn requires it); the license; the status with its verification date; and at least one source id.
- **FR-004**: Each row MUST state exactly one recommended North Star value per stage (repeated or marked unchanged where it doesn't change), never a list of options without a recommendation.
- **FR-005**: Each row MUST give, in one line each, why the value is right for an enterprise, the trade-off it accepts, and the condition under which a customer should deviate and who approves the deviation (AI council or platform owner, following the control baseline rule).
- **FR-006**: Settings that already have a North Star default in the control baseline (web search grounding, AI providers operating as Microsoft subprocessors and as independent processors, in-product feedback) MUST link to that default and MUST NOT restate the value. The register MAY add the path, scope, role, and verification step the control baseline doesn't have.
- **FR-007**: Settings owned by a companion baseline (Agents, #24; Copilot in Teams meetings, #35; usage-based or pay-as-you-go billing, #27 and #36; Edge and client policies, #34) MUST link to that home and MUST NOT set a value. Where the companion page doesn't exist yet, the row MUST name the owning issue and say the value is deferred there.
- **FR-008**: A setting that adds a data flow, data source, or AI provider MUST default to "off until evaluated" in section 11 or record a decision, in line with section 02's rule that new providers and tools stay off until evaluated.
- **FR-009**: The proposed North Star values in issue #23 MUST be used as the starting point and changed only where verified facts differ; each change MUST be recorded with its reason. In particular, the value for *Microsoft Copilot in admin centers* MUST account for the verified fact that the Microsoft 365 Admin agent is pre-installed for all admins and every write action needs admin confirmation [NEEDS CLARIFICATION: keep the issue's "off until a section 11 evaluation, then on for admin roles", or keep Microsoft's default (on for all admins) because the agent can act only within each admin's existing roles and with confirmation?].
- **FR-010**: Pin Copilot Chat MUST be recorded as fixed Microsoft behavior, not a decision.
- **FR-011**: Each row MUST have a verification step (where the applied value shows, and the propagation time where Learn documents one, or a statement that Learn doesn't document it) and a rollback note.
- **FR-012**: The page MUST have a generic diagram and a product-specific diagram, each with a title, legend, caption, description, and sources, listed in the diagram index. The diagrams MUST show the Copilot > Settings categories, the services some settings hand off to (Microsoft 365 Apps admin center Cloud Policy, Teams admin center, Edge management service, Purview, Viva, and any others kept in scope), and each setting's North Star value class (on, scoped to groups, off until evaluated, linked elsewhere) in a way that stays readable in grayscale.
- **FR-013**: The section 02 catalog entry *Copilot settings and release preferences* and the section 10 capabilities and controls page MUST link to the register. The section 05 control baseline default settings MUST link to the register for settings it doesn't cover.
- **FR-014**: Every new source MUST be added to the source register; S-486 MUST be re-verified and its note updated to cover the Copilot actions and Other settings lists. Every row MUST be on the revalidation checklist.
- **FR-015**: Group names MUST stay `<placeholders>`; the page MUST NOT contain tenant identifiers. Tenant-specific values stay in the organization-specific annex (section 05 *Deferred detail*).
- **FR-016**: Changes to existing North Star defaults MUST follow the control baseline rule (the AI council decides, for a documented reason); the register MUST NOT change an existing default.
- **FR-017**: The page MUST follow the page structure, decision log, and source citation conventions in `docs/contributing.md`, and `pwsh -File tools/validate-docs.ps1` MUST pass.

### Key Entities

- **Setting row**: one Copilot > Settings entry or linked Cloud Policy setting. Attributes: category, admin center name, path or policy name, scope, Microsoft default, North Star value per stage, reason, trade-off, deviation condition and approver, least-privileged role, license, status and verification date, verification step, rollback note, source ids.
- **Value class**: on; scoped to groups; off until evaluated; fixed by Microsoft; linked to another home.
- **Linked home**: the North Star page or companion issue that owns a setting the register links to instead of setting a value.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% of the settings Microsoft Learn lists under Copilot > Settings on the verification date (in the categories in scope) appear in the register.
- **SC-002**: 100% of register rows state exactly one North Star value per stage, with a reason, a trade-off, and a deviation condition with an approver.
- **SC-003**: 0 register rows restate a value that the control baseline or a companion baseline owns.
- **SC-004**: 100% of rows have a status, a verification date, a source id, a verification step, and a rollback note, and appear on the revalidation checklist.
- **SC-005**: A platform owner can determine the Foundation value, path, and role for any setting from the register alone, without opening another North Star page, for every row that isn't a link to another home.
- **SC-006**: The documentation validator passes with the new page, diagrams, sources, and links.

## Assumptions

- The audience works in a commercial Microsoft 365 tenant; government clouds are out of scope.
- The maturity stages are the ones section 10 defines; Agentic enterprise inherits the Scale value unless a row says otherwise.
- The license baseline is the control baseline's (Microsoft 365 E5 plus Microsoft 365 Copilot), with Copilot Chat available to every user.
- Out of scope: agent and tool settings (#24, #25), Teams meeting policy values (#35), Edge, Windows, and Microsoft 365 Apps client policies (#34), creating billing policies (#36), Cowork access (#27), Purview policy contents, Copilot Studio and Power Platform settings, and government clouds.
- The proposed values in issue #23 are proposals; clarify confirms or changes them.
