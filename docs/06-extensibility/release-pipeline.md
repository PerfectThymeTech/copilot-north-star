---
title: Release pipeline for extensions
section: 06-extensibility
status: foundation
audience: [platform owner, maker/developer, security and compliance reviewer, operations and support]
last-reviewed: 2026-11-19
diagram-style: reference
length-justification: The stage table, the preview rule, and the worked build plan together let a maker plan a Medium-tier release end to end without other pages, which a shorter page could not do.
---

# Release pipeline for extensions

## Summary

Extensions published to the organization move from source control through one pipeline: validate, package, test, approve by tier, publish. Medium and High extensions need source control and the automated pipeline; business makers' Medium-tier skills-only plugins use a shared pipeline run by the platform team. Low extensions may be packaged manually with a catalog entry. Learn documents no approval automation or rollback, so approval stays manual and rollback means redeploying the previous version. High-tier releases add a manual control next to any preview tool. Personal and user-shared extensions are outside the pipeline.

## Purpose and audience

Platform owners run the pipelines; makers submit changes; security and compliance reviewers check evidence; operations and support handle rollouts. Package rules: [Build standard](./build-standard.md). Copilot Studio is out of scope.

## Key considerations

### Release pipeline: environments

- Environments: development (personal deployment), test (test tenant or scoped test audience, nonproduction data), production (published to the organization).
- On Learn, separate test and production tenants are optional [S-134]. A candidate sharing the released plugin's identity can change resources existing users rely on before approval [S-134]; give Medium and High candidates a separate identity or tenant (North Star practice).
- Microsoft 365 Developer Program sandbox eligibility is limited, and a configurable sandbox can't buy Copilot licenses; sideloading needs the "Upload custom apps" policy [S-270].

### Release pipeline: who needs the pipeline

North Star default, adjustable:

- **Medium and High extensions published to the organization** through the Microsoft 365 admin center: source control and the automated pipeline required.
- **Business makers' Medium-tier skills-only plugins** use a shared pipeline run by the platform team: the maker commits skill files to a template repository, and the pipeline validates, packages, and tests them; approval and publishing follow the tier.
- **Low extensions published to the organization**: source control recommended; manual packaging allowed with a catalog entry.
- **Personal skills, and plugins or Agent Builder agents shared with specific people**: user-managed, outside the pipeline ([Publishing and catalog](./publishing-and-catalog.md)).

### Release pipeline: stages and evidence

Evidence is cumulative: Low needs a catalog entry; Medium and High need the pipeline run record, test results, and approval record.

| Stage | Checks | Evidence (Low / Medium / High) | Owner |
|---|---|---|---|
| Validate | Pull request: `wiqd plugin validate --mode source`, no credentials; trusted job: `--mode package` on the exact ZIP (same App Validation Library as upload); failed responsible AI validation blocks publishing [S-134], [S-125], [S-253] | Validation result / plus run record / same | Pipeline |
| Package | Version bump; `wiqd plugin package`; `wiqd plugin publish --dry-run --no-runtime --no-network` [S-134] | Package version / candidate record: ZIP, source revision, tool version, environment [S-134] / same | Pipeline |
| Test | Tests by tier in [Testing and operations](./testing-and-operations.md), in every target host [S-135] | Self-test / test results and threat-model review / plus red-team results | Maker; pro developer |
| Approve | Approver by [risk tier](../04-governance-operating-model/risk-tiers.md); the pipeline doesn't automate administrator approval [S-134] | Catalog entry / approval record / same | Approver by tier; administrator |
| Publish | `wiqd plugin publish` submits to the organization catalog; set the audience per [Publishing and catalog](./publishing-and-catalog.md) [S-134] | Release record and registry entry (all tiers) | Platform team |

### Release pipeline: CI/CD tooling

- Learn gives GitHub Actions and Azure Pipelines fragments [S-134]; Agents Toolkit CI/CD templates cover Agents Toolkit projects [S-264].
- Pull-request jobs get no credentials; only trusted jobs authenticate. Refresh-token pipeline authentication is "not yet released or fully validated" (verified 2026-11-19) [S-134].
- `wiqd plugin publish` takes the project, not the ZIP; keep source fixed and verify the submitted version [S-134].

### Release pipeline: update and rollback

- Learn documents no rollback and warns: "Don't assume that a new upload replaces an existing entry or preserves its availability settings." Unblocking doesn't restore an earlier version [S-268].
- North Star practice: keep each approved package and source revision; on a failed rollout, block the plugin in Agents > Tools (a basic governance action, included with Microsoft 365 plans [S-081]) if users are at risk, redeploy the previous package version through the same route, and verify availability and the delivered version [S-268].
- Cowork users who shared a plugin directly select Share again after uploading a new version [S-007].
- North Star default, adjustable: the pipeline releases on a monthly schedule; two consecutive stable monthly releases meet the Production criterion in [Stage criteria](../10-roadmap-maturity/stage-criteria.md).

### Release pipeline: preview tooling and High-tier releases

- Record the pinned tool and schema versions from [Build standard](./build-standard.md), with status and date for preview items, in the release record.
- Learn conflicts on whether Work IQ Dev Tools is generally available, and the MCP server Requests tab is preview (verified 2026-11-19) [S-270], [S-125], [S-084]. So every High-tier release follows the section 04 preview rule in [Risk tiers](../04-governance-operating-model/risk-tiers.md): next to any preview tool or feature, add validation on upload in the Microsoft 365 admin center and manual review of the approval record.

### Release pipeline: worked build plan

A Medium-tier Cowork plugin with two skills and a remote MCP server:

1. **Builder**: a pro developer, since the package has a connector ([Maker enablement](./maker-enablement.md)); MCP hosting per [Connectors and actions](./connectors-and-actions.md).
2. **Structure and version**: the sample layout in [Build standard](./build-standard.md); `version` 1.0.0, pinned `manifestVersion`.
3. **Environments**: personal deployment, test audience with a separate candidate identity, production.
4. **Stages and evidence**: all five stages; run and candidate records, test results, threat-model review, approval record.
5. **Rollback**: previous version kept; block, redeploy, verify.

## Recommendations

1. Put every Medium and High extension in source control before its first release.
2. Offer business makers the shared pipeline instead of manual packaging.
3. Validate every pull request offline and every candidate ZIP in package mode.
4. Keep the previous approved package and test rollback before the first production release.
5. Add a manual control to every High-tier release that uses a preview tool.

## Diagrams

### D-06-07 – Release stages with tier gates

**Tier**: generic

```mermaid
flowchart LR
  PR["Change in source control"] --> V["Validate"]
  V --> P["Package (new version)"]
  P --> T["Test by tier"]
  T --> G{"Approved for the tier?"}
  G -- "No" --> PR
  G -- "Yes" --> PUB["Publish to audience"]
  PUB --> REG["Registry entry and catalog record"]
  PUB -. "Failed rollout" .-> RB["Redeploy previous version"]
```

**Legend**: Rectangles are stages; the diamond is the approval gate, whose approver and evidence depend on the risk tier; the dashed arrow is the recovery path.

**Caption**: Supports deciding which stages and evidence a release needs and how to recover from a failed rollout.

**Description**: A change in source control is validated, packaged with a new version, and tested at the depth its tier requires. If the approver for the tier rejects it, it returns to source control. If approved, it is published to its audience and recorded in the registry and catalog. A failed rollout is recovered by redeploying the previous version.

**Sources**: [S-134], [S-135], [S-268].

### D-06-08 – Release pipeline in Microsoft 365

**Tier**: product-specific

![Diagram of the release pipeline: a pull request in a GitHub repository or Azure DevOps triggers Work IQ Dev Tools validation, a candidate package is built and tested by test users in Copilot Cowork in a test tenant or audience, the release approval gate passes it to the Microsoft 365 admin center for approval by tier, the admin publishes it to the approved audience, the entry appears in the Microsoft Agent 365 registries, and on a failed rollout the previous release is redeployed.](./diagrams/release-pipeline.drawio.svg)

**Steps**:

1. A pull request triggers offline validation with Work IQ Dev Tools.
2. A trusted job builds the candidate package with a new version and validates the exact ZIP.
3. The candidate is deployed to the test tenant or test audience and tested by tier (dashed: test evidence goes to the release approval gate).
4. The release approval gate submits the package to the Microsoft 365 admin center, where the approver for the tier approves it.
5. The admin publishes it to the approved audience.
6. The entry appears in the Agent 365 registries.
7. On a failed rollout, the previous release is redeployed from source control and its availability settings are verified.

**Legend**: Boundary boxes show scopes; numbered markers match the Steps list; the dashed connector is unnumbered. Official Microsoft Agent 365 icon from the Power Platform set [S-073] and Azure DevOps icon [S-005], shown as the organization's choice. Generic Microsoft 365 glyphs [S-002] show people, the candidate package, the approval gate, and the previous release. GitHub, Work IQ Dev Tools, and the Microsoft 365 admin center have no official icon and are labeled neutral shapes; Copilot Cowork is named in the test users label.

**Caption**: Shows where each release stage runs, where approval by tier happens, and how a release is rolled back.

**Description**: On the left, a maker works in a GitHub repository or Azure DevOps, which also keeps the previous release. In the pipeline, Work IQ Dev Tools validates pull requests, a trusted job builds the candidate package, and a release approval gate collects the evidence. The candidate is tested by test users in Copilot Cowork in a test tenant or audience. In production, the Microsoft 365 admin center approves the package by tier and publishes it to the approved audience, and Microsoft Agent 365 lists it in its registries. A failed rollout is recovered by redeploying the previous release.

**Sources**: [S-002], [S-005], [S-073], [S-082], [S-084], [S-134], [S-255], [S-268].

## Security, governance, and measurement implications

Approval records feed [Approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md); lifecycle gates stay in [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md). Pipeline credentials follow [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md); emergency removal follows [Incident response](../05-security-compliance-responsible-ai/incident-response.md). Failed rollouts feed [Measurement](../09-measurement-kpis/index.md). Registry inventory, basic actions (publish, block), and tenant-wide control of which tools (plugins, skills, connectors, and Microsoft MCP servers) Copilot and Microsoft platform agents can access are included with Microsoft 365 plans; policy templates and conditions-based rules need Agent 365 or Microsoft 365 E7 [S-081] ([Licensing and cost](../03-licensing-and-cost/index.md)).

## Known limitations and status

- Administrator approval isn't automated, and rollback isn't documented (verified 2026-11-19) [S-134], [S-268].
- Work IQ Dev Tools status conflicts across Learn pages; the MCP server Requests tab is preview (verified 2026-11-19) [S-270], [S-125], [S-084].
- Rollout timing for plugin packages: not documented by Microsoft (verified 2026-11-19).

## Deferred detail

- Deferred: Certification evidence templates per tier (deepen in 04-governance-operating-model)
- Covered in [Quality evaluation](../11-continuous-evaluation/quality-evaluation.md).
- Worked examples per persona and industry: [Worked examples](../08-integration-workflows/worked-examples.md)

## Related sections

- [Extensibility overview](./index.md)
- [Build standard](./build-standard.md)
- [Testing and operations](./testing-and-operations.md)
- [Publishing and catalog](./publishing-and-catalog.md)
- [Maker enablement](./maker-enablement.md)
- [Risk tiers](../04-governance-operating-model/risk-tiers.md)
- [Agent and extension lifecycle](../04-governance-operating-model/agent-and-extension-lifecycle.md)
- [Incident response](../05-security-compliance-responsible-ai/incident-response.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-007] Use plugins with Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugins
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-081] Microsoft Agent 365 - Service Descriptions: https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-084] Manage plugins, skills, and MCP servers in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers
- [S-125] Build plugins for Copilot Cowork: https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development
- [S-134] Integrate Work IQ Dev Tools into Microsoft 365 Copilot plugin CI/CD: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/plugin-ci-cd
- [S-135] Test and validate your plugin for Microsoft 365 Copilot: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/validate-plugin
- [S-253] Responsible AI Validation Checks for Declarative Agents: https://learn.microsoft.com/en-us/plugins/responsible-ai-validation
- [S-255] Overview of the Tools page in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-tools-overview
- [S-264] CI/CD templates - Teams: https://learn.microsoft.com/en-us/microsoftteams/platform/toolkit/use-cicd-template
- [S-268] Monitor, update, and retire your plugin or agent: https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/improve-plugin
- [S-270] Set Up Your Development Environment for a Microsoft 365 Copilot Plugin: https://learn.microsoft.com/en-us/plugins/prerequisites
