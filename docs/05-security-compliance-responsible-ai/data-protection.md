---
title: Data protection
section: 05-security-compliance-responsible-ai
status: foundation
audience: [security and compliance reviewer, platform owner, business-unit governance lead, operations and support]
last-reviewed: 2026-11-18
diagram-style: reference
length-justification: The inheritance, DLP status, and Cowork gap tables are needed so reviewers see every documented gap with its compensating control on one page.
---

# Data protection

## Summary

Microsoft 365 Copilot and Copilot Cowork respect sensitivity labels, encryption usage rights, and Microsoft Purview DLP. This page sets the labeling baseline, compares label inheritance, lists the DLP controls with status, and gives a compensating control for every documented Cowork gap. DLP for Copilot needs Microsoft 365 E5; E3 tenants use encryption without EXTRACT and restricted content discovery. A short subsection covers non-Microsoft AI apps (shadow AI).

## Purpose and audience

The security and compliance reviewer owns these controls, the platform owner configures them, and operations and support watch the evidence.

## Key considerations

### Data protection: labels, encryption, and usage rights

- Copilot returns encrypted content only when the user has both VIEW and EXTRACT; with VIEW only, it links to the item without summarizing [S-111], [S-044].
- S/MIME email is not returned; password-protected files are read only while open in the same app, and the password is not inherited [S-044].
- Encryption without a label is still checked, but new content does not inherit it [S-044].

### Data protection labeling baseline

North Star default, adjustable, before the controlled pilot:

- published labels with a default label for new documents and email;
- auto-labeling of sensitive information types (E5 [S-102]; E3 fallback: default label plus manual labeling, with label coverage checked for wave sites);
- encryption on the highest labels;
- mandatory labeling only for regulated business units ([Control baseline](./control-baseline.md)).

### Data protection label inheritance

| Behavior | Microsoft 365 Copilot | Copilot Cowork |
|---|---|---|
| Content that inherits | Word, PowerPoint, Outlook [S-044] | New Word, Excel, PowerPoint, Outlook, PDF [S-100] |
| Several labeled sources | Highest priority wins | Highest priority wins |
| User-defined permission labels | Not documented by Microsoft (verified 2026-11-18) | Not supported yet [S-100] |
| Over 50 MB, or label unavailable to user | Not documented by Microsoft (verified 2026-11-18) | No label applied [S-100] |

### DLP for Copilot, Copilot Chat, and Cowork

The location "Microsoft Copilot, Copilot Chat, and Copilot Cowork" is in the Custom policy template only [S-101]. Verified 2026-11-18:

| DLP control | Status | Cowork |
|---|---|---|
| Block web search for prompts with sensitive information types | Available | Supported |
| Block processing of prompts with sensitive information types | Preview, rolling out (2026-11-18) | Supported |
| Block labeled files and emails (email sent from 2025-01-01) | Available | Supported |
| Block external email | Preview (2026-11-18) | Not supported |

Limits: no scan of files uploaded into prompts; changes take up to four hours; simulation mode available [S-101].

Licensing: DLP that restricts Copilot from processing files and emails needs E5 or a Purview suite, while DLP for prompts is available to all users of Microsoft 365 Copilot and Copilot Chat (verified 2026-11-25) [S-236]. E3 fallback: encrypt the most sensitive content without EXTRACT, and use restricted content discovery [S-111], [S-092]. Plan choices: [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md).

### Cowork data protection gaps

Every documented Cowork gap [S-100], [S-101]:

| Gap | Status (date) | Compensating control | Owner |
|---|---|---|---|
| Data classification | Not supported (2026-11-18) | Labels and DLP, which Cowork supports; check label coverage of wave sites | security and compliance reviewer |
| Compliance Manager | Not supported (2026-11-18) | Manual control mapping at the quarterly governance review | security and compliance reviewer |
| Apps and agents dashboard, AI observability | Not shown; activity explorer only (2026-11-18) | Weekly sample in activity explorer and Audit | operations and support |
| User-defined permission labels | Not inherited yet (2026-11-18) | Keep such content out of Cowork scope, or an exception | security and compliance reviewer |
| Label above 50 MB or unavailable to user | Not applied (2026-11-18) | Manual labeling; review "artifact created" audit events | operations and support |
| DLP external email blocking | Not supported for Cowork (2026-11-18) | DLP on prompts and labeled files; approval prompt before sensitive actions [S-119]; access only through the spending policy | security and compliance reviewer |
| Custom compliance URL in policy tips | Not supported yet (2026-11-18) | Policy link in user guidance | adoption champion |

Cowork's "Don't ask again" applies only to the current conversation [S-119]; no admin control pre-authorizes actions by risk tier.

### Non-Microsoft AI apps (shadow AI)

A full shadow AI program is out of scope.

- **Discover**: Defender for Cloud Apps category "Generative AI", marking apps unsanctioned, and Purview DSPM activity on onboarded devices [S-120] (both E5 [S-102]); the Microsoft Security Dashboard for AI also shows shadow AI, licensing not stated (verified 2026-11-18) [S-118].
- **Limit**: inline DLP in Microsoft Edge for Business blocks text and file uploads to unmanaged AI apps on Intune-managed Windows devices [S-233]; block other browsers [S-120]. Endpoint DLP is E5 [S-107]; Edge inline DLP licensing: not documented by Microsoft (verified 2026-11-18).
- **Steer**: point users to Microsoft 365 Copilot as the approved alternative.
- **E3 fallback**: acceptable-use policy and proxy blocking.

## Recommendations

1. Publish the labeling baseline before the controlled pilot, and track label coverage of wave sites.
2. Create the Copilot DLP policy in simulation mode, then enforce: labeled files and web search first, sensitive prompts once the preview (verified 2026-11-18) reaches your tenant.
3. Apply the Cowork compensating controls and revalidate the gap table quarterly.
4. In E3 tenants, encrypt the most sensitive content without EXTRACT and use restricted content discovery.
5. Discover AI app use, block uploads in Edge on managed devices, and steer users to Microsoft 365 Copilot.

## Diagrams

### D-05-09 – Protection decision for a prompt

**Tier**: generic

```mermaid
flowchart LR
    P["Prompt"] --> S{"Sensitive data in prompt?"}
    S -- "Yes, policy blocks" --> B["Blocked, policy tip shown"]
    S -- "No" --> L{"Grounding content labeled and encrypted?"}
    L -- "No" --> R["Response"]
    L -- "Yes" --> U{"View and extract rights?"}
    U -- "View only" --> K["Link only, no summary"]
    U -- "Both" --> D{"Policy blocks this label?"}
    D -- "Yes" --> X["Content excluded"]
    D -- "No" --> R
    R --> N["New content inherits highest label"]
```

**Legend**: Diamonds are checks, rectangles are outcomes; arrows show the order of checks.

**Caption**: Supports deciding which control (prompt policy, label rights, or label-based policy) stops sensitive content at each point.

**Description**: A prompt with sensitive data can be blocked with a policy tip. Otherwise grounding content is checked: unlabeled content flows into the response; labeled and encrypted content needs both view and extract rights, and with view only the answer gives a link without a summary. A policy can still exclude content with a given label. New content created from the response inherits the highest-priority label.

**Sources**: Facts only: [S-044], [S-101], [S-111].

### D-05-10 – Data protection with Microsoft Purview, Copilot, and Microsoft Edge

**Tier**: product-specific

![Diagram of data protection: a user reaches Microsoft 365 Copilot and Copilot Cowork; Microsoft Purview DLP checks the Copilot prompt; sensitivity labels and usage rights limit grounding in SharePoint and OneDrive files; Cowork-created files inherit labels; Microsoft Edge for Business on an Intune-managed device blocks sensitive data to an unapproved AI app, which Purview DSPM also discovers.](./diagrams/data-protection.drawio.svg)

**Steps**:

1. Purview DLP checks the prompt for sensitive information types and can block processing or web search.
2. Grounding passes through sensitivity labels and usage rights, so only content with VIEW and EXTRACT is summarized.
3. Content Cowork creates in SharePoint or OneDrive inherits the highest-priority label.
4. Inline DLP in Microsoft Edge for Business blocks sensitive text and files sent to an unapproved AI app.

**Legend**: Boundary boxes show products; numbered markers match the Steps list; dashed lines are unnumbered supporting flows (DLP on labeled email, Intune managing Edge, DSPM discovering AI app use). Icons ([icon register](../12-appendix/icon-register.md)): Azure [S-005]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559]; logos under DR-142: Copilot [S-558], Exchange [S-560].

**Caption**: Shows where each data protection control acts on Copilot, Cowork, and unapproved AI apps.

**Description**: A user reaches Microsoft 365 Copilot and Copilot Cowork. Purview DLP checks the prompt; sensitivity labels and usage rights limit grounding in SharePoint and OneDrive files, and DLP also covers labeled email. Files Cowork creates inherit labels. On an Intune-managed Windows device, Edge for Business blocks sensitive data to an unapproved AI app, and Purview DSPM reports that app use.

**Sources**: [S-002], [S-005], [S-044], [S-100], [S-101], [S-111], [S-120], [S-233], [S-558], [S-559], [S-560].

## Security, governance, and measurement implications

Label coverage feeds SEC-L and DLP matches feed SEC-O in [Measurement](../09-measurement-kpis/kpi-catalog.md). Exceptions for Cowork gaps follow [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md); data decisions follow [Data governance oversight](../04-governance-operating-model/data-governance-oversight.md).

## Known limitations and status

- Blocking prompts with sensitive information types is preview and rolling out; check whether it reached your tenant (verified 2026-11-18) [S-101].
- Blocking external email is preview and not supported for Cowork (verified 2026-11-18) [S-101].
- Label behavior for user-defined permissions in Copilot: not documented by Microsoft (verified 2026-11-18).

## Deferred detail

- Deferred: tenant-specific label taxonomy and DLP policy catalog (deepen in 12-appendix)
- Network and cloud-app blocking of unapproved AI apps: [Network runbook](../08-integration-workflows/network-runbook.md)

## Related sections

- [Security, compliance, and responsible AI overview](./index.md)
- [Oversharing remediation](./oversharing-remediation.md)
- [Control baseline](./control-baseline.md)
- [Data governance oversight](../04-governance-operating-model/data-governance-oversight.md)
- [Risk tiers](../04-governance-operating-model/risk-tiers.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-044] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot & Microsoft 365 Copilot Chat: https://learn.microsoft.com/en-us/purview/ai-m365-copilot
- [S-092] SharePoint Advanced Management features in Microsoft Copilot licenses: https://learn.microsoft.com/en-us/sharepoint/sharepoint-advanced-management-features-copilot-license
- [S-100] Use Microsoft Purview to manage data security & compliance for Microsoft 365 Copilot Cowork: https://learn.microsoft.com/en-us/purview/ai-copilot-cowork
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-102] Copilot controls security and governance: https://learn.microsoft.com/en-us/microsoft-365/copilot/copilot-controls/copilot-controls-security-governance
- [S-107] How do I apply Zero Trust principles to Microsoft Copilot?: https://learn.microsoft.com/en-us/security/zero-trust/copilots/zero-trust-microsoft-365-copilot
- [S-111] Configure usage rights for the Azure Rights Management service: https://learn.microsoft.com/en-us/purview/rights-management-usage-rights
- [S-118] Security for Microsoft Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/security-microsoft-copilot
- [S-119] Application card: Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/responsible-ai/copilot-cowork-application-card
- [S-120] Manage generative AI apps: https://learn.microsoft.com/en-us/copilot/manage/manage-generative-ai-apps
- [S-233] Block sharing with unmanaged AI apps in Microsoft Edge for Business: https://learn.microsoft.com/en-us/purview/dlp-create-policy-block-to-ai-via-edge
- [S-236] Microsoft Purview service description: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-365-service-descriptions/microsoft-365-tenantlevel-services-licensing-guidance/microsoft-purview-service-description
- [S-558] Copilot logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_copilot.svg
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
- [S-560] Exchange logo (Microsoft Learn): https://learn.microsoft.com/en-us/media/logos/logo_exchange.svg
