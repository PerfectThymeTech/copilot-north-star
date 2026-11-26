---
title: Tenant and environments
section: 08-integration-workflows
status: foundation
audience: [platform owner, enterprise architect, security and compliance reviewer]
last-reviewed: 2026-11-23
diagram-style: reference
length-justification: The environment topology, both North Star defaults, the residency behavior table with its documented gaps, and the readiness checklist must sit together so a platform owner can prepare a new country or test environment from one page.
---

# Tenant and environments

## Summary

Integrations need a known place to test and a known place for data. This page sets two North Star defaults: test in the production tenant with a scoped test audience and nonproduction data, using a dedicated test tenant only when justified; and use Microsoft 365 Multi-Geo for multinational organizations, unless the organization relies on the EU Data Boundary, which then takes precedence. It states where Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, and connector data are stored, with status and documented gaps, and gives the tenant, environment, and residency readiness checklist. The network and identity checklists are on the [Network runbook](./network-runbook.md) and [Identity runbook](./identity-runbook.md) pages.

## Purpose and audience

Platform owners set up environments and tenant settings; enterprise architects place data and custom integration components; security and compliance reviewers decide residency trade-offs. Commercial cloud is assumed. Copilot Studio is out of scope.

## Key considerations

### Tenant and environments topology

| Environment | Purpose | Data | Audience | When used |
|---|---|---|---|---|
| Development | Build and debug (personal deployment) | Test data only | The maker or developer | Every change |
| Test (default) | Function, permission, and tier tests | Nonproduction: test instances of business systems, nonproduction hosting | Scoped test audience in the production tenant | Every release candidate |
| Production | Approved use | Production | Approved audience | After tier approval |
| Dedicated test tenant | Changes that can't be scoped to a test audience | Nonproduction | Test accounts | Only when justified, with the justification recorded |

Release steps follow the [Release pipeline](../06-extensibility/release-pipeline.md). Microsoft 365 Developer Program instant sandboxes issued to eligible enterprise customers since July 2026 allow add-on purchases (E5, 25 licenses) [S-326]. Microsoft 365 Copilot licenses there are a paid purchase; a Cowork trial in a sandbox is not documented by Microsoft (verified 2026-11-20) [S-327].

### Tenant and environments test default

**North Star default, adjustable**: extensions, custom integration components, and integration changes are tested with a scoped test audience in the production tenant using nonproduction data (test instances of business systems and nonproduction hosting environments). A dedicated test tenant is used only when justified (for example High-tier custom integration components or tenant-level changes that can't be scoped to a test audience), with the justification recorded. Conditional Access changes start in report-only mode ([Identity runbook](./identity-runbook.md)).

### Tenant and environments Multi-Geo default

**North Star default, adjustable**: every multinational organization (users in several countries) uses Microsoft 365 Multi-Geo, except where the organization relies on the EU Data Boundary. Multi-Geo customers are not in scope for the EU Data Boundary [S-318], so the EU Data Boundary takes precedence, and Multi-Geo is used only after the security and compliance reviewer accepts losing EU Data Boundary scope, recorded as a decision.

Multi-Geo is an add-on license per user hosted in a satellite geography. Enterprise Agreement customers buy at least 5% of eligible users; small business and education plans don't qualify. Multi-Geo tenants also lose the flex routing setting [S-318]. Cost: [Microsoft 365 Multi-Geo add-on](../03-licensing-and-cost/purchasing-and-bundles.md#microsoft-365-multi-geo-add-on).

### Tenant and environments residency behavior

| Service or data | Where stored (Multi-Geo behavior) | Status (date) | Source |
|---|---|---|---|
| Copilot and Copilot Chat interactions | User's Preferred Data Location, else the Primary Provisioned Geography; stored per interacting user | Documented (verified 2026-11-20) | [S-314] |
| Cowork | Committed when the tenant's Default Geography is on Microsoft's country list; workspace files and skills follow OneDrive and SharePoint residency; storage by Preferred Data Location not documented | Conflict and gap (verified 2026-11-20) | [S-105], [S-006] |
| Advanced Data Residency | Copilot and Copilot Chat interaction content in the Local Region Geography; needs Advanced Data Residency for all users | Documented (verified 2026-11-20) | [S-315] |
| EU Data Boundary | Copilot is an EU Data Boundary service; flex routing may run inference outside it at peak; Cowork supports GPT models only; Claude models stay outside until they move in, starting December 2026 | Changing (verified 2026-11-20) | [S-232], [S-316], [S-317], [S-238] |
| Synced connector content | Tenant's region; Multi-Geo behavior not documented | Gap (verified 2026-11-20) | [S-275] |
| Custom integration components | Hosting region rule in [Hosting architecture](./hosting-architecture.md) | North Star rule | – |

Conflict (verified 2026-11-20): Cowork residency is framed as "same as Copilot" [S-006] but committed by the tenant's Default Geography [S-105], while Copilot uses the user's Preferred Data Location [S-314]. Plan Cowork by the Default Geography. Residency commitments: [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md).

### Tenant and environments readiness checklist

| Area | Check | Evidence | Owner | Single home |
|---|---|---|---|---|
| Tenant | Tenant country and each country with users listed | Admin center data location [S-318] | platform owner | This page |
| Residency | EU Data Boundary reliance decided before Multi-Geo | Decision record with reviewer acceptance | security and compliance reviewer | This page |
| Residency | Satellite users licensed and Preferred Data Location set | License and user attribute reports | platform owner | This page; cost: [section 03](../03-licensing-and-cost/purchasing-and-bundles.md) |
| Residency | Cowork and connector gaps accepted or mitigated | Decision record | security and compliance reviewer | [Section 05](../05-security-compliance-responsible-ai/compliance-and-privacy.md) |
| Environment | Scoped test audience and nonproduction test instances ready | Group and test-instance list | platform owner | This page |
| Environment | Dedicated test tenant justified, if used | Justification record | platform owner | This page |
| Residency | Custom integration components in the users' geography | Hosting design | enterprise architect | [Hosting architecture](./hosting-architecture.md) |

### Tenant and environments edge cases

- An organization relying on the EU Data Boundary expands to several countries: the EU Data Boundary takes precedence; Multi-Geo follows only after the security and compliance reviewer accepts losing that scope.
- A change can't be scoped to a test audience (for example a tenant-wide setting): use a dedicated test tenant and record why; Conditional Access changes still start in report-only mode.
- Users and data sit in different geographies: Copilot stores each interaction in the user's Preferred Data Location, while source documents stay where they are [S-314].

## Recommendations

1. Create the scoped test audience and nonproduction test instances before the first integration release.
2. Use a dedicated test tenant only with a recorded justification.
3. Decide EU Data Boundary reliance before buying Multi-Geo, and record the reviewer's acceptance if Multi-Geo goes ahead.
4. Set Preferred Data Location for satellite users before they use Copilot.
5. Track the Cowork and synced connector residency gaps as open items at each revalidation.
6. Host custom integration components in the geography of the data they process.

## Diagrams

### D-08-07 – Environments and geographies

**Tier**: generic

```mermaid
flowchart LR
  D["Development: personal deployment"] --> Q{"Can the change be scoped to a test audience?"}
  Q -- "yes (default)" --> T["Scoped test audience in the production tenant, nonproduction data"]
  Q -- "no, justified and recorded" --> X["Dedicated test tenant"]
  T --> P["Production tenant: approved audience"]
  X --> P
  P --> G{"Users in several countries?"}
  G -- "no" --> PG["Primary geography only"]
  G -- "yes" --> E{"Relies on a regional data boundary?"}
  E -- "no" --> M["Primary and satellite geographies"]
  E -- "yes" --> R{"Reviewer accepts losing boundary scope?"}
  R -- "yes, recorded" --> M
  R -- "no" --> PG
```

**Legend**: Rectangles are environments or geography layouts; diamonds are decisions; arrow labels are decision outcomes.

**Caption**: Supports choosing the test environment for a change and whether to add satellite geographies.

**Description**: A change starts in a personal development deployment. If it can be scoped to a test audience, it is tested by a scoped test audience in the production tenant with nonproduction data; otherwise, with a recorded justification, in a dedicated test tenant. Both lead to the production tenant. If users are in several countries and the organization doesn't rely on a regional data boundary, the tenant uses primary and satellite geographies. If it relies on such a boundary, satellite geographies follow only when the reviewer accepts losing boundary scope; otherwise the tenant stays in its primary geography.

**Sources**: North Star design; facts [S-318]

### D-08-08 – Environments and geographies in Microsoft 365 and Azure

**Tier**: product-specific

![Diagram of tenant and environments: a maker or developer uses a personal deployment, then a scoped test audience with nonproduction data in the production Microsoft 365 tenant, or a dedicated test tenant only when justified. In the production tenant, users in the primary geography and in a satellite geography use Microsoft 365 Copilot and Copilot Cowork, with user data in OneDrive and SharePoint by Preferred Data Location. Each geography has an Azure region running custom integration components on Container Apps. An EU Data Boundary check comes before users are placed in the satellite geography.](./diagrams/tenant-and-environments.drawio.svg)

**Steps**:

1. The maker or developer tests a change in a personal deployment.
2. The candidate moves to the scoped test audience in the production tenant, with nonproduction data.
3. A dedicated test tenant is used only when justified (dashed).
4. Copilot stores user data by Preferred Data Location, here in the primary geography.
5. Copilot calls custom integration components deployed in an Azure region of the same geography.
6. Before users are placed in a satellite geography (Multi-Geo), the security and compliance reviewer completes the EU Data Boundary check and records any acceptance.

**Legend**: Boundary boxes show the development area, the dedicated test tenant, the production Microsoft 365 tenant with its test audience and geographies, and the Azure subscription with one region per geography. Numbered markers match the Steps list; the dashed connector is optional; unnumbered connectors show users reaching Copilot and Cowork and repeat steps 4 and 5 in the satellite geography. Generic Microsoft 365 glyphs [S-002] show the developer (Person), the personal deployment (Laptop), users and test users (People), the dedicated test tenant (Building Cloud), and OneDrive and SharePoint (Document). The Azure icon [S-005] shows Container Apps (the organization's choice of compute). Microsoft 365 Copilot and Copilot Cowork have no official icon and share a labeled neutral shape.

**Caption**: Shows where a change is tested and where user data and custom integration components live in a Multi-Geo tenant.

**Description**: In Development, a maker or developer tests a change in a personal deployment. The candidate moves to the scoped test audience inside the production Microsoft 365 tenant, or, only when justified, to a dedicated test tenant. In the production tenant, users in the primary geography and in a satellite geography use Microsoft 365 Copilot and Copilot Cowork, which store user data in OneDrive and SharePoint in the user's geography. Copilot and Cowork in each geography call custom integration components on Container Apps in an Azure region of the same geography. A connector from the primary to the satellite geography marks the EU Data Boundary check before Multi-Geo.

**Sources**: [S-002], [S-005], [S-105], [S-314], [S-318]

## Security, governance, and measurement implications

- A dedicated test tenant justification and the Multi-Geo acceptance are recorded decisions; exceptions to the hosting region rule follow [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md).
- Residency commitments, Advanced Data Residency, and EU Data Boundary obligations are owned by [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md); this page states the product behavior only.
- Test results from the scoped test audience are release evidence in the [Release pipeline](../06-extensibility/release-pipeline.md).

## Known limitations and status

- Not documented by Microsoft (verified 2026-11-20): Cowork storage by Preferred Data Location [S-105]; Multi-Geo behavior of synced connector content [S-275]; a Cowork trial in a Developer Program sandbox [S-327].
- Claude models come into the EU Data Boundary starting December 2026 (verified 2026-11-20) [S-238]; flex routing is on by default for eligible tenants created after 2026-03-25 (verified 2026-11-20) [S-316].
- Government and sovereign clouds: residency, Multi-Geo, and sandbox options differ and aren't assessed here.

## Deferred detail

- Deferred: Tenant-specific Multi-Geo and residency configuration (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Integration and workflows overview](./index.md)
- [Network runbook](./network-runbook.md)
- [Identity runbook](./identity-runbook.md)
- [Hosting architecture](./hosting-architecture.md)
- [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md)
- [Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md)
- [Release pipeline](../06-extensibility/release-pipeline.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-105] Data Residency for Microsoft 365 Copilot and Copilot Chat: https://learn.microsoft.com/en-us/microsoft-365/enterprise/m365-dr-service-copilot
- [S-232] Data, privacy, and security for Microsoft Copilot: https://learn.microsoft.com/en-us/copilot/plan/microsoft-365-copilot-privacy
- [S-238] Enable Claude models only for Copilot experiences in Microsoft 365 apps: https://learn.microsoft.com/en-us/copilot/implement/copilot-anthropic-apps
- [S-275] Microsoft 365 Copilot connectors FAQ: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/frequently-asked-questions
- [S-314] Data Residency for Microsoft 365 Copilot Offerings: https://learn.microsoft.com/en-us/microsoft-365/enterprise/m365-dr-service-copilot-offerings
- [S-315] Advanced Data Residency commitments: https://learn.microsoft.com/en-us/microsoft-365/enterprise/m365-dr-adr-commitments
- [S-316] Copilot flex routing: https://learn.microsoft.com/en-us/microsoft-365/copilot/copilot-flex-routing
- [S-317] Choose a model for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-models
- [S-318] Microsoft 365 Multi-Geo: Overview and requirements: https://learn.microsoft.com/en-us/microsoft-365/enterprise/microsoft-365-multi-geo
- [S-326] Microsoft 365 Developer Program FAQ: https://learn.microsoft.com/en-us/office/developer-program/microsoft-365-developer-program-faq
- [S-327] Purchase Copilot licenses from your Microsoft 365 Developer Program sandbox: https://learn.microsoft.com/en-us/office/developer-program/purchase-copilot-licenses
