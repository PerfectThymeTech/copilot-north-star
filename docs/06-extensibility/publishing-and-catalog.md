---
title: Publishing and catalog
section: 06-extensibility
status: foundation
audience: [platform owner, maker/developer, business owner, operations and support, security and compliance reviewer]
last-reviewed: 2026-11-19
diagram-style: reference
length-justification: The page is the single home of the catalog, user-managed, and retirement defaults and holds the full approval-to-retirement trace.
---

# Publishing and catalog

## Summary

Extensions published to the organization need administrator approval in the Microsoft 365 admin center, reach a scoped audience, and appear on the Plugins page. The Microsoft Agent 365 registries plus a governance record form the catalog. Personal and user-shared extensions are user-managed and controlled after the fact. Retirement gets 30 days' notice. Registry inventory, basic governance actions, and tenant-wide tool control are included with Microsoft 365 plans [S-081].

## Purpose and audience

Platform owners publish, catalog, and retire; makers search and submit; business owners decide retirement; operations and support send notices. Copilot Studio is out of scope.

## Key considerations

### Publishing paths and audience

- Share for testing (`wiqd plugin share`, or Cowork "Only you"), publish to the organization (`wiqd plugin publish` or admin upload, then approval), or publish publicly through Partner Center [S-251], [S-126].
- Tenant-distributed packages skip Microsoft 365 App Store validation [S-125], [S-126], so the [pipeline](./release-pipeline.md) and the tier approval ([Risk tiers](../04-governance-operating-model/risk-tiers.md)) are the quality gate.
- Users find approved extensions on the Plugins page under Built by your org (Agent 365 SDK agents: Agents for your team) [S-254].

### Publishing controls and licenses

License per [S-081] ([Licensing and cost](../03-licensing-and-cost/purchasing-and-bundles.md)); some Agent 365 controls are not available in GCC.

| Control (admin center) | Behavior | License |
|---|---|---|
| Agents > Settings > Agent and plugin access | Categories: built by Microsoft, built by your organization, built by external publishers (verified 2026-12-15) [S-087]. Apply [Agent 365 settings S01–S04](../04-governance-operating-model/agent-365-settings.md#agent-365-settings). | Not listed in [S-081] |
| Agents > Tools > Requests | Org-wide publication waits for approval; MCP Requests tab is preview [S-126], [S-084] | Included |
| Agents > Tools > plugin > Users | All users, No users, Specific users and groups [S-259] | Included |
| Block, unblock (Tools, Agent registry) | Everyone, including share recipients; new conversations; per package [S-126], [S-086] | Included |
| Tenant-wide tool control (plugins, skills, connectors, Microsoft MCP servers) | Tool-level control rolling out [S-084] | Included (verified 2026-11-25) [S-081] |
| Policy templates, agent DLP, Defender tool-invocation blocking | See [section 05](../05-security-compliance-responsible-ai/agent-and-extension-security.md) | Agent 365 or E7; DLP, Defender not in GCC |

Status verified 2026-11-19 unless noted. A single skill in a package can't be blocked, so package a skill that may need separate control on its own [S-259]. Agent Builder sharing [S-265]: [Maker enablement](./maker-enablement.md).

### Catalog model

North Star default, adjustable: for extensions published to the organization, the Microsoft Agent 365 agent and tools registries are the system of record. A governance record holds the owner of Tools registry entries, risk tier, recertification date, support contact, reuse count, and catalog status, and links to the registry entry. The version of plugins, skills, and MCP servers comes from the package manifest in source control; the record links to the source repository. The Tools registry shows Name, Status, Type, and Publisher, not owner or version [S-255]; the Agent registry includes both [S-082]. Connectors, vendor-hosted servers, custom integration components, and reverse-direction consumers also get records under the [one integration inventory](../08-integration-workflows/integration-operations.md) rule.

| Field | Source (registry or governance record) | Required for |
|---|---|---|
| Owner | Agent registry; record for Tools entries | Ownerless process |
| Version | Agent registry; manifest via repository link | Update, rollback |
| Hosts, dependencies | Record [S-122] | Reuse, clean-up |
| Risk tier, recertification date, support contact, reuse count | Record | Approval, support, reuse measures |
| Audience | Availability setting | Notice |
| Status | Registry (Available, Blocked) plus record | Lifecycle |

Search before building: reuse, configure, extend, or build new [S-122]. When a partner or store agent duplicates an internal extension, the catalog owner decides reuse or retire.

### Catalog status lifecycle

Draft → in review → published → deprecated → retired. Blocked is reachable from published or deprecated (a block in Agents > Tools or a security incident); unblocking returns to published, otherwise the extension is retired. Unblocking doesn't restore an earlier version [S-268].

### User-managed extensions

North Star default, adjustable: personal skills ("Only you" in Cowork [S-258]; personal skills in Copilot Chat [S-133]) and plugins or Agent Builder agents shared with specific people [S-265] are outside the catalog and pipeline, because sharing with specific people needs no admin approval and no single tenant setting turns it off [S-126]. Only Agent Builder controls who may share.

- **After the fact**: block publishers, plugins, or MCP servers in Agents > Tools [S-126]; [DLP](../05-security-compliance-responsible-ai/data-protection.md) [S-101]; audit of plugin activity, including shared plugins, under Copilot activities (a share event: not documented by Microsoft, verified 2026-11-19) [S-126]; monthly review of shared items in the registries, including "Shared by creator" agents [S-082].
- **Built-in limits**: a shared plugin can only do what Microsoft 365 controls allow, grants no new access, and its connectors can't be authorized on a user's behalf [S-126].
- **No threshold** is enforceable; acceptable-use guidance asks users to publish to the organization, the only controlled path, instead of sharing widely.
- **Known product gap** with compensating controls: owner platform owner; revalidated at every review; re-decided when Microsoft adds a sharing control.

### Catalog retirement

North Star default, adjustable: 30 days' notice to current users, with a named replacement or migration steps, before retirement or a breaking new major version; immediate removal for security incidents through [Incident response](../05-security-compliance-responsible-ai/incident-response.md). Learn: stop distribution and access, clean up plugin-only resources, keep shared ones, and verify; blocking doesn't revoke consent or stop external services [S-128]. Ownerless extensions: [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md).

### Trace from approval to retirement

1. **Approve**: the tier approver approves in Agents > Tools > Requests [S-084].
2. **Publish to a group**: set Users to Specific users and groups [S-126].
3. **Catalog**: check the registry entry; create the governance record; status published [S-255].
4. **Find**: users open the Plugins page, Built by your org [S-254].
5. **Update**: bump the version through the pipeline; an upload may not replace the entry or keep availability settings, so verify both in Agents > Tools [S-268]. Cowork owners re-share [S-007]. A breaking major version starts the notice.
6. **Roll back**: no rollback is documented [S-268]; redeploy the previous version from source control and verify availability (North Star practice).
7. **Deprecate**: give 30 days' notice; status deprecated.
8. **Retire**: block, uninstall, or delete the tenant-uploaded package, clean up, and verify [S-128]; status retired.

## Recommendations

1. Publish beyond personal use only through organization approval, to a pilot group first.
2. Create the governance record before an extension is published.
3. Package skills that may need separate blocking as separate plugins.
4. Run the monthly review of shared items and block on findings.
5. Verify availability after every upload; keep the previous package for rollback.

## Diagrams

### D-06-13 – Catalog status lifecycle

**Tier**: generic

```mermaid
flowchart LR
  D["Draft"] --> R["In review"]
  R -- "approved" --> P["Published"]
  R -- "rejected" --> D
  P -- "replacement or end of use" --> X["Deprecated"]
  X -- "notice period ends" --> T["Retired"]
  P -- "block or incident" --> B["Blocked"]
  X -- "block or incident" --> B
  B -- "unblock" --> P
  B -- "not restored" --> T
```

**Legend**: Rectangles are catalog statuses; labeled arrows are the events that move an extension between them.

**Caption**: Supports deciding the next catalog status of an extension, including the blocked exception.

**Description**: An extension starts as a draft and goes into review. Approval publishes it; rejection returns it to draft. A published extension is deprecated when it is replaced or no longer needed, and retired when the notice period ends. A block or security incident moves a published or deprecated extension to blocked; unblocking returns it to published, otherwise it is retired.

**Sources**: [S-128], [S-268]

### D-06-14 – Publishing and catalog in Microsoft 365

**Tier**: product-specific

![Diagram of publishing and catalog: a maker submits an extension to Requests under Agents > Tools in the Microsoft 365 admin center, the approver for the tier approves it, the admin sets availability to specific users and groups, the extension appears in the Microsoft Agent 365 agent and tools registries with a governance record, users find it on the Plugins page, items shared with specific people are reviewed monthly and blocked on findings, and retirement blocks or deletes the package after notice to users.](./diagrams/publishing-and-catalog.drawio.svg)

**Steps**:

1. A maker, after testing with "Only you", submits the extension for publication to the organization.
2. The approver for the tier approves the request in Agents > Tools > Requests.
3. The admin sets availability to specific users and groups, and the entry appears in the registries.
4. The platform owner creates the governance record with owner, tier, version link, and status.
5. Users in the audience find and install it from the Plugins page under Built by your org.
6. Items shared with specific people, including "Shared by creator" agents, are reviewed monthly (dashed: findings lead to a block).
7. Retirement blocks, uninstalls, or deletes the package after 30 days' notice to users.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; dashed connectors are unnumbered. Icons ([icon register](../12-appendix/icon-register.md)): Power Platform [S-073]; Microsoft 365 glyphs [S-002]; Fluent UI System Icons [S-559].

**Caption**: Shows which admin center control and catalog record act at each step from submission to retirement.

**Description**: On the left, a maker submits an extension, and other makers share items with specific people. In the Microsoft 365 admin center, Agents > Tools holds Requests, availability, the monthly review, and the block, uninstall, or delete actions; Agents > Settings sets publisher access and Agent Builder sharing (dashed to shared items). The catalog holds the Microsoft Agent 365 registries and the governance record. Users find the extension on the Plugins page and receive the retirement notice.

**Sources**: [S-002], [S-073], [S-082], [S-084], [S-126], [S-128], [S-254], [S-255], [S-559]

## Security, governance, and measurement implications

Approvals follow [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md); threats are in [Extension threat model](./extension-threat-model.md). Catalog coverage and reuse feed [Measurement](../09-measurement-kpis/index.md).

## Known limitations and status

- Not documented by Microsoft (verified 2026-11-19): Tools registry owner and version, a share audit event, package rollback [S-255], [S-126], [S-268].
- Preview or rolling out (verified 2026-11-19): MCP Requests tab, tool-level control [S-084].

## Deferred detail

- Deferred: Governance record template and registry export automation (deepen in 04-governance-operating-model)
- Worked examples per persona and industry: [Worked examples](../08-integration-workflows/worked-examples.md)

## Related sections

- [Extensibility overview](./index.md)
- [Release pipeline](./release-pipeline.md)
- [Maker enablement](./maker-enablement.md)
- [Risk tiers](../04-governance-operating-model/risk-tiers.md)
- [Agent and extension security](../05-security-compliance-responsible-ai/agent-and-extension-security.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-007] Use plugins with Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugins
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-086] Governance and Lifecycle actions for agents available in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-087] Agent settings in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings
- [S-101] Microsoft Purview DLP for Microsoft 365 Copilot and Cowork: https://learn.microsoft.com/en-us/purview/dlp-microsoft365-copilot-location-learn-about
- [S-122] Choose capabilities for your Microsoft 365 Copilot plugin: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/choose-plugin-components
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-126] Manage plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-manage-plugins
- [S-128] Retire your Microsoft 365 Copilot plugin: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/retire-plugin
- [S-133] Build skills for Microsoft 365 Copilot Chat: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/build-copilot-chat-skills
- [S-251] Choose how to publish and distribute your plugin: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/publish
- [S-254] Understand Agents in Microsoft Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/copilot-agent-store
- [S-255] Overview of the Tools page in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-tools-overview
- [S-258] Customize Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-customize
- [S-259] Govern access, tools, and connections for plugins and agents: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/manage
- [S-265] Share and manage agents built in Agent Builder: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/agent-builder-share-manage-agents
- [S-268] Monitor, update, and retire your plugin or agent: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/improve-plugin
- [S-559] Fluent UI System Icons: https://github.com/microsoft/fluentui-system-icons
