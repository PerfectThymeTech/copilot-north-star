# Contract: Copilot settings register page

Page: `docs/05-security-compliance-responsible-ai/copilot-settings-baseline.md`. Extends the section subpage contract (`specs/002-licensing-cost-management/contracts/section-subpage.md`).

## Front matter

```yaml
---
title: Copilot settings baseline
section: 05-security-compliance-responsible-ai
status: foundation
audience: [platform owner, security and compliance reviewer, AI council, cost owner]
last-reviewed: 2026-12-11
diagram-style: reference
length-justification: <one sentence: the register's two tables must stay on one page so a tenant can be configured and checked from it>
---
```

## Headings, in order

Summary; Purpose and audience; Key considerations, with these subsections:

1. `### Copilot settings register: rules` — how to read the stages (Agentic enterprise inherits Scale; "off until evaluated" turns on from Controlled pilot after the evaluation unless section 10 gives a later stage, Copilot Frontier opens for the Frontier subset at Controlled pilot without a prior evaluation because section 11 evaluates preview features in that subset, and a row whose named review isn't a section 11 evaluation stays Off until that review approves a deviation), the six value classes ([data-model.md](../data-model.md) Value class), the fixed texts for Fixed by Microsoft and Linked elsewhere rows (approver "none"; *Deviate when* "Not applicable: Microsoft enforces it" or "Decided at the linked home"), the coverage test ([data-model.md](../data-model.md) Coverage test), the "not stated on Learn" rule, and the approver split stated once next to the control baseline rule it extends (FR-016).
2. `### Copilot settings register: values` — one table.
3. `### Copilot settings register: rationale` — one table.

Then Recommendations; Diagrams (D-05-21, D-05-22 with Steps); Security, governance, and measurement implications; Known limitations and status; Deferred detail (tenant-specific group names and values in the organization-specific annex); Related sections; References.

## Values table columns (exact)

`| Setting | Category | Path or policy | Scope | Microsoft default | Foundation | Controlled pilot | Production | Scale | Class | Role | License | Status | Sources |`

## Rationale table columns (exact)

`| Setting | Why | Trade-off | Deviate when | Approver | Verify | Roll back |`

## Rows

The implementer first re-checks the full entry list on [S-486] and adds a row for any entry Learn lists that isn't below (FR-002). Values follow clarify; realization details follow research R2 and R3. `<placeholders>` stay as written.

| Setting | Category | Class | Value by stage (Foundation / Controlled pilot / Production / Scale) | Approver | Home or note |
|---|---|---|---|---|---|
| Copilot Frontier | User access | Off until evaluated | Off / Specific users and groups: `<frontier-subset>` / Same / Same | AI council | Section 07 Frontier subset from Controlled pilot, the stage section 10 already sets (FR-016); regulated business units excluded |
| Microsoft Copilot self-service purchases | User access | Off (decided) | Do not allow / Same / Same / Same | platform owner | After consulting the cost owner; "Allow trials only" for a funded discovery phase; role Billing Administrator through the MSCommerce PowerShell module [S-587]; Global Administrator only for the Settings > Org settings page |
| Pin Microsoft Copilot Chat | User access | Fixed by Microsoft | Fixed | none | [S-493] |
| Pin the Microsoft Copilot app to the Windows taskbar | User access | On | Pin for all devices at the section 07 Copilot Chat launch / Same / Same / Same | platform owner | Intune Administrator |
| Microsoft Copilot in admin centers | User access | Off until evaluated | Off / On for all admins / Same / Same | AI council | Deliberate change from Microsoft's default; agent registry scoping links to #24 |
| Copilot in Bing, Edge, and Windows | User access | Fixed by Microsoft | Fixed | none | Information only |
| Copilot in Edge | User access | Linked elsewhere | Linked | none | #34 |
| Copilot pay-as-you-go billing | User access | Linked elsewhere | Linked | none | #36 |
| Access to usage-based billing experiences | User access | Linked elsewhere | Linked | none | #27 owns the value. The row documents the request setting itself, not the spending policy: Copilot > Settings > All settings, audiences All users / Specific users and groups / No users, default All users, Global Administrator, up to 24 hours [S-591]; status "not shown on the Learn settings page" [S-486] |
| Microsoft Security Copilot | User access | Linked elsewhere | Linked | none | Out of scope, with a link |
| Agents | Data access | Linked elsewhere | Linked | none | #24 |
| AI providers operating as Microsoft subprocessors | Data access | Linked elsewhere | Linked | none | Control baseline default settings |
| AI providers operating as independent processors | Data access | Linked elsewhere | Linked | none | Control baseline default settings |
| Web search for Microsoft Copilot and Microsoft Copilot Chat | Data access | Linked elsewhere | Linked | none | Control baseline default; adds Cloud Policy *Allow web search in Copilot*, users or groups, Office Apps admin, verification |
| Azure DevOps data in Microsoft 365 Copilot | Data access | Off until evaluated | No users / Specific users and groups: `<engineering-groups>` / Same / Same | AI council | Section 11 evaluation in Foundation |
| People Skills in Microsoft Copilot | Data access | Off until evaluated | Off (leave setup incomplete, or disable user experiences and AI inferencing in a configured tenant) / Same / Same / Same | AI council | Turned on only as a deviation after the section 09 privacy review |
| Recommendations for Microsoft Copilot licensing | Data access | On | On / Same / Same / Same | platform owner | Feeds section 03 entitlement and reclamation |
| Data security and compliance | Data access | Linked elsewhere | Linked | none | Microsoft Purview, section 05 data protection |
| Copilot in Power Platform and Dynamics 365 | Data access | Linked elsewhere | Linked | none | Out of scope, with a link |
| Copilot image generation | Copilot actions | On | On / Same / Same / Same | AI council | Tenant-wide |
| Screen and camera sharing | Copilot actions | Off until evaluated | Off / On after the section 11 evaluation, including the coverage test, passes / Same / Same | AI council | Learn has no coverage statement (R4.3); coverage test inside the section 11 evaluation |
| Advanced package uploads | Copilot actions | Scoped to groups | Specific users or groups: `<release-pipeline-identities>`, `<maker-test-group>` / Same / Same / Same | AI council | Deviation: a `<maker-sandbox-group>`; membership changes of the named groups go to the platform owner |
| Copilot in Teams meetings | Copilot actions | Linked elsewhere | Linked | none | #35 |
| Copilot custom dictionary | Other settings | On | Uploaded and maintained by the platform owner / Same / Same / Same | platform owner | No confidential or personal terms |
| Copilot diagnostics logs | Other settings | Off (decided) | No standing submissions; one submission per Microsoft support case after a security and compliance review / Same / Same / Same | platform owner | Global Administrator: Learn's only steps require it, and no narrower role is documented |
| Search | Copilot app | Linked elsewhere | Linked | none | Microsoft Search and item insights, Settings > Search & intelligence; Search Administrator for Microsoft Search settings [S-588]; Global Administrator only for item insights, which Learn requires [S-589] |
| Create (brand kit) | Copilot app | On | *Elevated role for Brand Managers* and *Restrict brand kit creation* set to `<brand-managers>` / Same / Same / Same | platform owner | Owned by the brand team |
| Copilot key | Copilot app | Linked elsewhere | Linked | none | #34 |
| Create and view Copilot Pages and Copilot Notebooks | Copilot app | On | Enabled for all users once the coverage test passes / Same / Same / Same | AI council | Office Apps admin; coverage test in Foundation |
| Enable code previews for AI-generated content in Microsoft Copilot Chat and Copilot Pages | Copilot app | On | Enabled for all users once the coverage test passes / Same / Same / Same | AI council | Learn has no coverage statement (R4.2); coverage test in Foundation |

Categories for entries Learn moves are taken from [S-486] on the verification date; the category column above is the plan's best reading and is corrected during implementation without reopening a gate. T001 (2026-12-11) corrected three categories and two setting names; see research R2.
