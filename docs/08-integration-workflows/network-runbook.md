---
title: Network runbook
section: 08-integration-workflows
status: foundation
audience: [platform owner, operations and support, security and compliance reviewer]
last-reviewed: 2026-11-23
diagram-style: reference
length-justification: The runbook table, checklist, TLS bypass default, and unapproved AI app controls must sit together so the platform owner can configure and verify every exception from one page.
---

# Network runbook

## Summary

Microsoft 365 Copilot and Copilot Cowork depend on long-lived, encrypted connections that proxies and inspection devices often break. This runbook lists each traffic class they need, with treatment, verification test, owner, and source. The North Star default bypasses TLS inspection and proxy authentication for those Microsoft 365 endpoints; data controls stay in Microsoft Purview and DLP. The page also covers controls for unapproved AI apps. Its checklist is the second of three platform foundation checklists, after [Tenant and environments](./tenant-and-environments.md) and before [Identity runbook](./identity-runbook.md).

## Purpose and audience

Platform owners configure proxies, firewalls, and secure web gateways; operations and support run the tests; security and compliance reviewers accept the TLS bypass and approve the AI app controls. Commercial cloud is assumed. Copilot Studio is out of scope.

## Key considerations

### Network runbook table

Endpoint sets come from the Microsoft 365 IP Address and URL web service [S-313]; rows N1 to N7 add what Copilot, Cowork, and integrations need, with local values as `<placeholders>`. Verified 2026-11-20; no row is labeled preview.

| Traffic or endpoint | Treatment | Verification | Owner | Source (status) |
|---|---|---|---|---|
| N1 Microsoft 365 required endpoints, by category | Direct local egress; no TLS inspection or proxy authentication for Optimize and Allow | Monthly: lists match the web service version | platform owner | [S-313], [S-309]; category names conflict |
| N2 Whole `*.cloud.microsoft`; WebSocket Secure to `*.office.com`, `*.cloud.microsoft`, `copilot.cloud.microsoft` | Allow the whole domain; bypass TLS decryption; don't block WebSockets or cut connections early | WebSocket test: Copilot app and Microsoft 365 connectivity tests from each `<network location>` | operations and support | [S-160], [S-310] |
| N3 Copilot app endpoints (update, experimentation, download, sign-in) | Allow; Microsoft's list isn't exhaustive | Install, update, and sign in to the Copilot app | operations and support | [S-311] |
| N4 Cowork: `*.gateway.prod.island.powerapps.com:443`, `copilot.cloud.microsoft`, sign-in, Microsoft Graph | Allow the wildcard; no TLS inspection (not supported); streams with no timeout or at least 30 minutes; IP-based firewalls use the PowerPlatformInfra service tag | Streaming test: a Cowork task runs over 30 minutes without frozen updates | operations and support | [S-312]; page updated 2026-11-18 |
| N5 Sign-in domains | Bypass; decrypt only for tenant restrictions header insertion, if the organization chooses proxy header injection | Decryption rules list no other Microsoft 365 domain | security and compliance reviewer | [S-319] |
| N6 Microsoft static egress to MCP servers | Optional allow-listing at the central API gateway (the organization's choice): static egress list with its EU subnet, plus Cowork's PowerPlatformInfra ranges; not for agent-to-agent calls; never replaces authentication | Weekly: `<gateway allow list>` matches the published lists | platform owner | [S-333], [S-312]; seven days' notice of changes |
| N7 Microsoft Graph connector agent (on-premises Windows host) | Outbound 443; no proxy authentication (not supported) | Connection test from each `<connector agent host>` | platform owner | [S-328] |

### Network runbook TLS bypass default

**North Star default, adjustable**: bypass TLS inspection and proxy authentication for the Microsoft 365 endpoints Copilot and Cowork use, including WebSocket connections and Cowork's long-lived streaming connections, per Microsoft's network principles [S-308], [S-310]. Data controls stay in Purview and DLP ([Data protection](../05-security-compliance-responsible-ai/data-protection.md)). Decrypting the sign-in domains for tenant restrictions header insertion is the one exception Microsoft documents [S-319], used only if the organization chooses that option (the organization's choice; [Identity runbook](./identity-runbook.md)).

Microsoft's principles: bypass TLS decryption, traffic interception, deep packet inspection, and content filtering for Microsoft 365 domains; proxy authentication and blocking WebSockets or QUIC cause connectivity issues [S-308]. TLS break and inspect and proxy authentication are incompatible with Optimize and Allow endpoints [S-309]; decryption can cause fallbacks, timeouts, or failures [S-310].

### Network runbook bandwidth and latency

Egress Microsoft 365 traffic locally with local DNS, avoid hairpins through central security stacks or distant gateways, and assess bypassing proxies and duplicate inspection [S-308]. Copilot- or Cowork-specific bandwidth figures: not documented by Microsoft (verified 2026-11-20).

### Network runbook readiness checklist

| Area | Check | Evidence | Owner | Single home |
|---|---|---|---|---|
| Network | N1 applied from the current web service version | Change record with version | platform owner | This page |
| Network | N2 WebSocket test passes at every `<network location>` | Test results | operations and support | This page |
| Network | N3 Copilot app installs, updates, and signs in | Test result | operations and support | This page |
| Network | N4 Cowork streaming test passes over 30 minutes | Test result | operations and support | This page |
| Network | N5 decryption limited to sign-in domains, only for the chosen option | Proxy rule export | security and compliance reviewer | [Identity runbook](./identity-runbook.md) |
| Network | N6 allow list current, token validation still on (if used) | Gateway policy export | platform owner | [Hosting architecture](./hosting-architecture.md) |
| Network | N7 connector agent connects without proxy authentication | Connection test result | platform owner | This page |
| Network | Unapproved AI app controls enforced | Blocked-app test | security and compliance reviewer | [Data protection](../05-security-compliance-responsible-ai/data-protection.md) |

### Network runbook Cowork browser tasks

Cowork browser tasks run in Microsoft Edge on the user's device under its Conditional Access, DLP, and tenant browsing policies [S-006], [S-115], so they use the device's network path. Device and browsing policies: [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md).

### Network runbook unapproved AI apps

Section 05 owns the shadow AI control requirement ([Data protection](../05-security-compliance-responsible-ai/data-protection.md)); these controls enforce it at the network and cloud-app level. Which to deploy is the organization's choice; plans: [Purchasing and bundles](../03-licensing-and-cost/purchasing-and-bundles.md). Table verified 2026-11-20.

| Control | Product | What it blocks or limits | License | Status |
|---|---|---|---|---|
| Generative AI category, unsanctioned apps | Microsoft Defender for Cloud Apps, enforced by Defender for Endpoint Network Protection | Unsanctioned apps on onboarded devices [S-120], [S-323] | Defender for Endpoint with Network Protection [S-323] | No preview label |
| Artificial Intelligence web category | Global Secure Access (Microsoft Entra Internet Access) | Sites that use generative AI [S-324] | Entra Internet Access (Entra Suite or standalone) plus Entra ID P1 or P2 [S-387] | Generally available [S-387] |
| Shadow AI discovery | Global Secure Access | Discovers AI apps and SaaS MCP servers with risk scores; doesn't block [S-325] | Microsoft Entra Internet Access [S-387] | No preview label |
| DLP for unmanaged AI apps | Microsoft Purview DLP in Microsoft Edge for Business | Sensitive text and file uploads on Intune-managed Windows devices [S-233] | Not documented by Microsoft | No preview label |

## Recommendations

1. Apply rows N1 to N7 before the pilot, refresh endpoint lists from the web service on a schedule, and rerun the WebSocket and streaming tests after every proxy or firewall change.
2. Keep data controls in Purview and DLP instead of inspecting Copilot and Cowork traffic.
3. Decrypt sign-in domains only if proxy header injection is the chosen tenant restrictions option.
4. Treat gateway IP allow-listing as defense in depth, never as authentication.
5. Block unapproved AI apps with Defender for Cloud Apps or Global Secure Access, and point users to Copilot.

## Diagrams

### D-08-09 – Traffic classes and treatment

**Tier**: generic

```mermaid
flowchart LR
  U["User device"] --> C{"Traffic class?"}
  C -- "productivity cloud endpoints" --> B["Direct local egress, no TLS inspection or proxy authentication"]
  B --> M["Productivity cloud service"]
  C -- "general internet" --> I["Proxy or secure web gateway with inspection"]
  I --> W["Internet sites"]
  C -- "unapproved AI app" --> X["Blocked by web category or device network protection"]
  I -.->|"sign-in domains only, if header injection is chosen"| S["Identity provider sign-in"]
```

**Legend**: Rectangles are traffic treatments or destinations; the diamond is the classification; arrow labels are traffic classes. The dotted arrow is the one documented decryption exception.

**Caption**: Supports deciding which traffic bypasses inspection, which is inspected, and which is blocked.

**Description**: Traffic from a user device is classified. Productivity cloud endpoints use direct local egress without TLS inspection or proxy authentication and reach the productivity cloud service. General internet traffic goes through a proxy or secure web gateway with inspection to internet sites. Traffic to an unapproved AI app is blocked by a web category or by device network protection. The proxy decrypts only the identity provider's sign-in domains, and only if header injection is chosen for tenant restrictions.

**Sources**: North Star design; facts [S-308], [S-319], [S-323], [S-324]

### D-08-10 – Network paths for Copilot and Cowork

**Tier**: product-specific

![Diagram of the network runbook: in the on-premises corporate network, Microsoft Edge on the user's laptop reaches Microsoft 365 Copilot and Copilot Cowork in the Microsoft 365 service boundary through the proxy and firewall without TLS inspection; the IP address and URL web service refreshes the proxy and firewall lists; the laptop's traffic to an unapproved AI app on the internet is blocked by Microsoft Entra Internet Access in Global Secure Access, and Microsoft Defender for Cloud Apps sends unsanctioned apps to the laptop's Network Protection; Microsoft 365 Copilot's static egress reaches the central API gateway in the organization's Azure subscription.](./diagrams/network-runbook.drawio.svg)

**Steps**:

1. Copilot traffic from Microsoft Edge reaches `*.cloud.microsoft` over WebSocket Secure, bypassing TLS inspection and proxy authentication.
2. Cowork streams to the Cowork gateway with no proxy timeout, or at least 30 minutes.
3. The proxy and firewall endpoint lists are refreshed from the IP address and URL web service.
4. An unapproved AI app is blocked by the Global Secure Access Artificial Intelligence category or, after Defender for Cloud Apps unsanctions it, by Network Protection on the device (dashed).
5. Microsoft's static egress reaches the organization's central API gateway, which may allow-list it but still validates tokens.

**Legend**: Boundary boxes show the on-premises corporate network with the user device, the Microsoft 365 service boundary, the organization's Azure subscription, the internet (vendor services), Microsoft Defender, and the optional Global Secure Access. Numbered markers match the Steps list; dashed connectors are blocking or policy paths; unnumbered connectors are the user's path through the proxy and the device's path to Global Secure Access. Generic Microsoft 365 glyphs [S-002] show the laptop (Laptop) and the unapproved AI app (Globe). The Microsoft Entra icon [S-003] shows Microsoft Entra Internet Access; the Azure icon [S-005] shows API Management (the organization's choice of gateway). Microsoft Edge, the proxy, the firewall, Microsoft 365 Copilot, Copilot Cowork, the web service, and Microsoft Defender for Cloud Apps have no official icon in these sets and are labeled neutral shapes.

**Caption**: Shows which paths bypass inspection, where endpoint lists come from, how unapproved AI apps are blocked, and where Microsoft's egress enters the organization.

**Description**: In the on-premises corporate network, Microsoft Edge on the user's laptop sends Copilot and Cowork traffic through the proxy and firewall, without TLS inspection, to Microsoft 365 Copilot and Copilot Cowork in the Microsoft 365 service boundary. The IP address and URL web service refreshes the proxy and firewall lists. The laptop's traffic through Global Secure Access to an unapproved AI app on the internet is blocked by Microsoft Entra Internet Access, and Microsoft Defender for Cloud Apps passes unsanctioned apps to Network Protection on the laptop. Copilot's static egress reaches the central API gateway (Azure API Management) in the organization's Azure subscription.

**Sources**: [S-002], [S-003], [S-005], [S-160], [S-312], [S-313], [S-323], [S-324], [S-333]

## Security, governance, and measurement implications

- Without network inspection of Copilot and Cowork traffic, Purview DLP, sensitivity labels, and audit are the compensating controls ([Data protection](../05-security-compliance-responsible-ai/data-protection.md), [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md)).
- Inspecting Copilot or Cowork traffic anyway needs an [exception](../04-governance-operating-model/approvals-and-exceptions.md) and risks the failures Microsoft lists [S-310], [S-312].
- Passed verification tests are Foundation-stage evidence ([Roadmap and maturity](../10-roadmap-maturity/stage-criteria.md)).

## Known limitations and status

- Category names conflict (verified 2026-11-20): the network principles page no longer uses the Optimize, Allow, and Default names, while the endpoints web service and the managing endpoints page still do [S-308], [S-309], [S-313]. This runbook uses the web service categories.
- A Cowork-specific WebSocket requirement: not documented by Microsoft; Cowork documents streaming connections instead (verified 2026-11-20) [S-312].
- Government clouds: Cowork in GCC uses its own destination and application ID (verified 2026-11-20) [S-312]; other clouds aren't assessed here.

## Deferred detail

- Network readiness measure (REL-L): [KPI catalog](../09-measurement-kpis/kpi-catalog.md).
- Deferred: Tenant-specific proxy and firewall configurations (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Integration and workflows overview](./index.md)
- [Tenant and environments](./tenant-and-environments.md)
- [Identity runbook](./identity-runbook.md)
- [Hosting architecture](./hosting-architecture.md)
- [Data protection](../05-security-compliance-responsible-ai/data-protection.md)
- [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md)
- [Control baseline](../05-security-compliance-responsible-ai/control-baseline.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-003] Microsoft Entra architecture icons: https://learn.microsoft.com/en-us/entra/architecture/architecture-icons
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-115] Copilot Cowork local browser tasks: https://learn.microsoft.com/en-us/copilot/cowork/cowork-local-browser
- [S-120] Manage generative AI apps: https://learn.microsoft.com/en-us/copilot/manage/manage-generative-ai-apps
- [S-160] Microsoft Copilot requirements: https://learn.microsoft.com/en-us/copilot/plan/microsoft-copilot-requirements
- [S-233] Block sharing with unmanaged AI apps in Microsoft Edge for Business: https://learn.microsoft.com/en-us/purview/dlp-create-policy-block-to-ai-via-edge
- [S-308] Microsoft 365 network connectivity principles: https://learn.microsoft.com/en-us/microsoft-365/enterprise/microsoft-365-network-connectivity-principles
- [S-309] Managing Microsoft 365 endpoints: https://learn.microsoft.com/en-us/microsoft-365/enterprise/managing-office-365-endpoints
- [S-310] Bypass TLS decryption for Microsoft 365 and Microsoft Copilot: https://learn.microsoft.com/en-us/microsoft-365/enterprise/network-intermediation
- [S-311] Add Microsoft Copilot endpoints to your allow list: https://learn.microsoft.com/en-us/copilot/plan/add-copilot-endpoints-allowlist
- [S-312] Cowork network endpoints: https://learn.microsoft.com/en-us/copilot/cowork/cowork-network-endpoints
- [S-313] Microsoft 365 IP Address and URL web service: https://learn.microsoft.com/en-us/microsoft-365/enterprise/microsoft-365-ip-web-service
- [S-319] Set up tenant restrictions v2: https://learn.microsoft.com/en-us/entra/external-id/tenant-restrictions-v2
- [S-323] Govern discovered apps: https://learn.microsoft.com/en-us/defender-cloud-apps/governance-discovery
- [S-324] Web content filtering categories: https://learn.microsoft.com/en-us/entra/global-secure-access/reference-web-content-filtering-categories
- [S-325] Shadow AI discovery: https://learn.microsoft.com/en-us/entra/global-secure-access/concept-shadow-ai-discovery
- [S-328] Microsoft Graph connector agent: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/connector-agent
- [S-333] Static IP addresses for MCP and federated connectors: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-network-requirements
- [S-387] What is Global Secure Access?: https://learn.microsoft.com/en-us/entra/global-secure-access/overview-what-is-global-secure-access
