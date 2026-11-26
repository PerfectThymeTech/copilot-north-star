---
title: Build standard for skills and plugins
section: 06-extensibility
status: foundation
audience: [maker/developer, platform owner, security and compliance reviewer, enterprise architect]
last-reviewed: 2026-11-19
diagram-style: reference
length-justification: The authoring table, versioning rules, and sample layout are the checklist reviewers use for every skill and plugin, so splitting them would force readers to jump between pages.
---

# Build standard for skills and plugins

## Summary

Every skill and plugin follows one authoring standard so that reviewers can read it, the pipeline can validate it, and the catalog can trace it. A skill is a folder with a `SKILL.md` file (Agent Skills open standard); a plugin is an installable package with an app manifest, icons, skills, and connector declarations. The standard sets structure, instruction quality, manifest and version rules, dependencies, and what must never be embedded: secrets, personal data, and tenant identifiers. Work IQ Dev Tools is the recommended pro-code tool, but Learn conflicts on its status, so tool and schema versions are pinned and labeled. Releasing is covered in [Release pipeline](./release-pipeline.md).

## Purpose and audience

Makers and pro developers build to this standard; platform owners and security and compliance reviewers review against it; enterprise architects check dependencies. Who may build which type is set in [Maker enablement](./maker-enablement.md). Copilot Studio is out of scope.

## Key considerations

### Build standard: authoring rules

| Element | Rule | Why |
|---|---|---|
| Skill folder | `skills/<name>/SKILL.md`; optional `references/` (loaded on demand) and `scripts/` (executed, not loaded) [S-125] | Same format in every host [S-121] |
| Skill front matter | `name` 1–64 characters, kebab-case, same as the folder; `description` 1–1,024 characters [S-125], [S-133] | Validation; the description triggers the skill |
| Skill body | Under about 5,000 tokens; move detail to `references/` [S-125] | Only front matter is always loaded |
| Instruction quality | One job per skill; a description that states the trigger; one or two examples; no rules that conflict with other skills (North Star rule) | Predictable selection; reviewable scope |
| Plugin package | App manifest 1.28 to 1.30 (latest 1.30); `color.png` 192×192; `outline.png` 32×32; `agentSkills` up to 20; `agentConnectors` up to 10 [S-125], [S-250] | Upload validation |
| Unsupported content | Claude `commands/`, `agents/`, and `hooks/` folders [S-125] | Not supported in Cowork |
| Declarative agent | Schema 1.9; instructions up to 8,000 characters; 1–10 actions; up to 12 conversation starters; optional `sensitivity_label` [S-139] | Current schema limits |
| Data protection | Set `sensitivity_label` when the agent handles labeled content [S-139]; Copilot Chat skill files keep their labels in tenant-scoped SharePoint Embedded containers, without user-defined permissions or Double Key Encryption [S-133] | Labels follow content; configure in [Data protection](../05-security-compliance-responsible-ai/data-protection.md) |
| Dependencies | List every connector, MCP server, and API with its owner and endpoint in the README [S-122] | Review and recertification see the reach |
| Never embed | Secrets (reference credentials through a vault `referenceId`), personal data, tenant identifiers [S-137], [S-125] | Packages are copied and shared |
| Developer details | `privacyUrl` and `termsOfUseUrl` required; the manifest root rejects unknown fields [S-125] | Upload fails otherwise |

Label behavior for skills in Cowork and in declarative agents: not documented by Microsoft (verified 2026-11-19).

### Build standard: versioning

- The manifest `version` follows semantic versioning, and changes to the manifest should change the version [S-250]. Bump it on every release (North Star rule): patch for wording fixes, minor for a new skill or tool, major for a breaking change such as a removed skill or tool or a wider connector scope.
- A new major version triggers the retirement notice in [Publishing and catalog](./publishing-and-catalog.md).
- `manifestVersion` is the schema version: `wiqd plugin create` pins 1.29; hand-written Cowork examples use 1.28 [S-125]. Keep a value every target host supports.

### Build standard: tooling and pinning

- **Work IQ Dev Tools** (`wiqd` CLI) is the recommended pro-code tool for plugins and declarative agents [S-129]. Status conflict on Learn (verified 2026-11-19): "generally available" on the prerequisites page [S-270] and the MCP and API plugins page [S-267]; "preview" on the Cowork development page [S-125]; "preview … experimental, prerelease" on the federated connectors overview [S-164].
- **Microsoft 365 Agents Toolkit** remains for existing projects, lower-level control, and custom-engine agents [S-129], [S-261].
- **Agent Builder** builds no-code agents; one Cowork page says "Plugin Builder (formerly Agent Builder)" [S-125], and the North Star keeps "Agent Builder" (verified 2026-11-19).
- Pin the exact approved Work IQ Dev Tools release and record `wiqd --version` [S-134]; pin `manifestVersion` and the declarative agent schema; label preview items with status and date in the README; change a pin only through a reviewed change that reruns validation.

### Build standard: sample layout

A plugin with two skills and one remote MCP server, with placeholder values:

```text
contoso-expenses/
├─ appPackage/
│  ├─ manifest.json
│  ├─ color.png
│  ├─ outline.png
│  ├─ tools/contoso-expenses-tools.json
│  └─ skills/
│     ├─ expense-summary/SKILL.md
│     └─ expense-check/
│        ├─ SKILL.md
│        └─ references/policy.md
├─ tests/
└─ README.md   (owner, tier, dependencies, pinned versions)
```

```json
{
  "manifestVersion": "1.29",
  "version": "1.0.0",
  "agentSkills": [{ "folder": "./skills/expense-summary" }, { "folder": "./skills/expense-check" }],
  "agentConnectors": [{
    "id": "contoso-expenses-mcp",
    "displayName": "Contoso expenses",
    "description": "Reads and updates expense reports",
    "toolSource": { "remoteMcpServer": {
      "mcpServerUrl": "https://mcp.contoso.com/mcp",
      "mcpToolDescription": { "file": "./tools/contoso-expenses-tools.json" },
      "authorization": { "type": "OAuthPluginVault", "referenceId": "<oauth-reference-id>" } } }
  }]
}
```

This is a fragment, not a complete manifest. Where the MCP server may run is set in [Connectors and actions](./connectors-and-actions.md).

## Recommendations

1. Start every plugin from the approved template repository with the layout above.
2. Review every skill against the instruction quality rule before it enters the pipeline.
3. Keep credentials in a vault and reference them by `referenceId`; reject any package with a secret.
4. Bump the manifest version on every release and treat a breaking change as a new major version.
5. Pin tool and schema versions in the README and label preview items with status and date.

## Diagrams

### D-06-05 – Plugin package anatomy

**Tier**: generic

```mermaid
flowchart LR
  P["Plugin package (zip)"] --> M["Manifest: version and schema version"]
  P --> I["Icons: color and outline"]
  P --> S["Skills folder (up to 20)"]
  S --> K["Skill: SKILL.md"]
  K --> R["references (loaded on demand)"]
  K --> X["scripts (executed)"]
  M --> C["Connector declarations (up to 10)"]
  C -.-> V["Credential reference (vault id)"]
  C -.-> E["Remote service (outside the package)"]
```

**Legend**: Rectangles are package parts; solid arrows mean "contains" or "declares"; dashed arrows point to items outside the package.

**Caption**: Supports checking that a package has the required parts and keeps credentials and services outside it.

**Description**: A plugin package contains a manifest with its version and schema version, two icons, and a skills folder with up to 20 skills. Each skill has a SKILL.md file, optional references loaded on demand, and optional scripts that run. The manifest declares up to 10 connectors; each connector points to a credential reference in a vault and to a remote service that runs outside the package.

**Sources**: [S-121], [S-125], [S-137], [S-250].

### D-06-06 – Building a plugin package

**Tier**: product-specific

![Diagram of building a plugin package: on a maker workstation a maker authors two skills, Work IQ Dev Tools declares an agentConnectors entry for a remote MCP server, the connector references credentials by id from the plugin vault or Azure Key Vault as the organization's choice, the manifest version is set, and the package is validated locally in source mode; Microsoft 365 Agents Toolkit is shown as the alternative for existing projects.](./diagrams/build-standard.drawio.svg)

**Steps**:

1. The maker authors two skills as `skills/<name>/SKILL.md` folders.
2. Work IQ Dev Tools adds an `agentConnectors` entry for the remote MCP server (dashed: the server runs outside the package).
3. The connector references its credentials by `referenceId` from a vault; no secret is in the package.
4. The maker sets `version` and the pinned `manifestVersion` in `manifest.json`.
5. The package is validated locally with `wiqd plugin validate --mode source`.

**Legend**: Boundary boxes show scopes; the dashed inner box groups vault options; numbered markers match the Steps list; the dashed connector is unnumbered. Official Azure Key Vault icon [S-005], shown as the organization's choice. Generic Microsoft 365 glyphs [S-002] show the maker, skills, icons, connector declarations, manifest, local check, and plugin vault. Work IQ Dev Tools, Microsoft 365 Agents Toolkit, and the remote MCP server have no official icon and are labeled neutral shapes.

**Caption**: Shows what a maker puts in a plugin package and what stays outside it.

**Description**: On the left, a maker on a workstation authors skills, uses Work IQ Dev Tools to declare connectors and set the version, and runs a local source check; Microsoft 365 Agents Toolkit is the alternative for existing projects. In the middle, the plugin package holds the skills, the icons, the agentConnectors entry, and the manifest. On the right, outside the package, credentials sit in the Microsoft plugin vault or Azure Key Vault and are referenced by id, and the remote MCP server runs separately.

**Sources**: [S-002], [S-005], [S-125], [S-129], [S-137], [S-250].

## Security, governance, and measurement implications

The authoring rules are build evidence for the [risk tier](../04-governance-operating-model/risk-tiers.md) review; security checks are in [Agent and extension security](../05-security-compliance-responsible-ai/agent-and-extension-security.md) and threats in [Extension threat model](./extension-threat-model.md). Dependency changes the owner makes, and tool changes by anyone, trigger recertification per [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md); Microsoft-side and vendor-side dependency changes are re-tested through [Quality evaluation](../11-continuous-evaluation/quality-evaluation.md). Template reuse feeds [Measurement](../09-measurement-kpis/index.md).

## Known limitations and status

- Work IQ Dev Tools status conflicts across Learn pages (verified 2026-11-19) [S-270], [S-267], [S-125], [S-164].
- Manifest versions differ by route: 1.28 in Cowork examples, 1.29 from `wiqd`, 1.30 latest [S-125], [S-250].
- Sensitivity label behavior for skills in Cowork and declarative agents: not documented by Microsoft (verified 2026-11-19).
- Tool description file: Learn conflicts on whether Cowork still needs it from manifest 1.29 [S-125], [S-137]; include it until Learn agrees (verified 2026-11-19).
- Custom plugins aren't supported in Cowork on mobile [S-125].

## Deferred detail

- Deferred: Certification evidence templates per tier (deepen in 04-governance-operating-model)
- Covered in [Quality evaluation](../11-continuous-evaluation/quality-evaluation.md).

## Related sections

- [Extensibility overview](./index.md)
- [Extension types](./extension-types.md)
- [Release pipeline](./release-pipeline.md)
- [Connectors and actions](./connectors-and-actions.md)
- [Publishing and catalog](./publishing-and-catalog.md)
- [Maker enablement](./maker-enablement.md)
- [Risk tiers](../04-governance-operating-model/risk-tiers.md)
- [Data protection](../05-security-compliance-responsible-ai/data-protection.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-121] Skills as plugin capabilities: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-type-skills
- [S-122] Choose capabilities for your Microsoft 365 Copilot plugin: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/choose-plugin-components
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-129] Choose Development Tools for Your Microsoft 365 Copilot Plugin: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/choose-plugin-development-tools
- [S-133] Build skills for Microsoft 365 Copilot Chat: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/build-copilot-chat-skills
- [S-134] Integrate Work IQ Dev Tools into Microsoft 365 Copilot plugin CI/CD: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-ci-cd
- [S-137] Configure Remote MCP Servers for Microsoft 365 Copilot Plugins: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/configure-plugin-mcp-servers
- [S-139] Declarative agent schema 1.9 for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/declarative-agent-manifest-1.9
- [S-164] Federated connectors overview: https://learn.microsoft.com/en-us/microsoft-365/copilot/connectors/federated-connectors-overview
- [S-250] Microsoft 365 app manifest schema reference: https://learn.microsoft.com/en-us/microsoft-365/extensibility/schema/
- [S-261] Microsoft 365 Agents Toolkit - Teams: https://learn.microsoft.com/en-us/microsoftteams/platform/toolkit/overview-agents-toolkit
- [S-267] MCP and API plugins for declarative agents: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/overview-plugins
- [S-270] Set Up Your Development Environment for a Microsoft 365 Copilot Plugin: https://learn.microsoft.com/en-us/plugins/prerequisites
