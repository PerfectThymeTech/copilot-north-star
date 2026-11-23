# Implementation Plan: Integration and Workflows

**Branch**: `007-integration-workflows` | **Date**: 2026-11-20 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/007-integration-workflows/spec.md`

## Summary

Deepen section 08 (`docs/08-integration-workflows`) into the single home for **how** the organization connects Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork to its systems, platform foundations, and business processes.
- Rewrite the section overview with the integration architecture at a glance, the North Star integration principles, a reading path (listing the three readiness checklists in order), and a table explaining how to produce each "Integration evidence:" item.
- Add ten pages:
  - integration patterns (ten-pattern catalog including the reverse direction and multi-agent hand-offs where Microsoft documents them; decision method; "reuse before build" preference order; synced connector permission rule; grounding through Microsoft Graph and Work IQ)
  - reference designs (seven vendor-neutral system categories)
  - tenant and environments (production tenant, scoped test audience by default, dedicated test tenant only when justified, Multi-Geo for multinational organizations unless the organization relies on the EU Data Boundary, Copilot and Cowork residency with status)
  - network runbook (endpoints, persistent connections, TLS inspection and proxy authentication bypass for Microsoft 365, verification, network and cloud-app blocking of unapproved AI apps)
  - identity runbook (tenant restrictions with both documented options as the organization's choice, reference Conditional Access table with placeholders, named locations, identities for agents and custom integration components)
  - workflow design (method and template, "AI prepares, the system approves", template mandatory for High-tier workflows, failure handling, Cowork capabilities with status)
  - hosting architecture (shared hosting platform and central API gateway, which also fronts custom-engine agent messaging endpoints where the channel allows while Foundry-published agents use Foundry's channel; automation workflows as custom integration components; business-unit hosting, vendor-hosted MCP servers connected directly, on-premises access over private connectivity, hosting region, metadata-only logging, environments, cost options)
  - integration operations (one inventory of integration records, including reverse-direction consumers with admin consent only after the record exists, service levels and resilience by tier, operating signals, recertification, how Microsoft Agent 365 and Microsoft Purview support integrations)
  - ITSM integration (ticket categories, approval and exception automation, Message center intake, access, license, and credit requests, containment playbooks with automation paths and status, including beta APIs labeled beta; least-privilege automation identities: managed identities, an administrative-unit-scoped group role, and a separate containment identity alerted on use)
  - worked examples (four end-to-end examples tied to section 07 personas, with adaptation guidance)

Every page carries a generic Mermaid diagram and a product-specific diagram in the reference-architecture style of sections 03 to 07. The worked examples page carries one product diagram per example. That makes 25 diagrams, D-08-01 to D-08-25. The existing D-08-01 and D-08-02 are replaced, and `integration-landscape.drawio.svg` is deleted (research R13). Product diagrams use official Azure, Microsoft Entra, Microsoft 365, and Power Platform icons; products without an official icon use labeled neutral shapes.

North Star defaults from the clarifications are labeled "North Star default, adjustable" on one home page each:
- Patterns and designs: the preference order; the synced connector rule; the reverse-direction rules.
- Platform foundations: the scoped test audience; Multi-Geo for multinational organizations with EU Data Boundary precedence; TLS inspection and proxy authentication bypass.
- Workflows: "AI prepares, the system approves"; the High-tier template threshold.
- Hosting: the hosting model; vendor-hosted direct connection; on-premises access; hosting region; logging.
- Operations: service levels; resilience and the business-critical classification; the one inventory.
- ITSM: Message center intake; access, license, and credit request flow; containment automation levels and paths.

Four research findings changed earlier clarifications. The user decided them on 2026-11-20 (spec Clarifications; research introduction):
- EU Data Boundary precedence over Multi-Geo;
- multi-agent hand-offs allowed where documented;
- tenant restrictions as the organization's choice;
- containment automation including beta APIs.

Azure services, Power Automate, Azure Logic Apps, and the ITSM tool are labeled the organization's choice.

Cross-section edits stay minimal (FR-001):
- A short Microsoft 365 Multi-Geo add-on subsection on the section 03 purchasing page (analysis decision 2026-11-20).
- REL-L, REL-O, and COS-O extended in section 09.
- An "Integration evidence:" clause per stage in section 10.
- Pointer links from the section 06 catalog page (integration inventory) and the section 04 autonomy policy ("AI prepares, the system approves").
- Resolved or re-pointed deferred entries in sections 02 to 08 and 11, with model selection re-pointed to section 11.
- The contributing follow-up topics and the README purpose of section 08.
- Appendix registers.

No validator change is needed.

## Technical Context

**Language/Version**: Markdown (GFM), Mermaid, draw.io (`.drawio.svg`, uncompressed XML), PowerShell 7+ for validation

**Primary Dependencies**: None at runtime. Authoring aids: the draw.io VS Code extension and the session-local reference diagram helper (`gen_reference.py`, not committed)

**Storage**: Files in the Git repository; icon sets in the ignored `docs/assets/icons/` (Azure, Microsoft Entra, Microsoft 365, Power Platform)

**Testing**: `tools/validate-docs.ps1` (unchanged) plus the reader tests in [quickstart.md](./quickstart.md)

**Target Platform**: GitHub rendering of Markdown, Mermaid, and SVG

**Project Type**: Documentation set

**Performance Goals**: N/A for the documentation. Reader goals come from the spec (SC-001 to SC-011), for example five workflows mapped to patterns in 20 minutes and a hosting design in 30 minutes. Integration components have no North Star response-time target; they stay within documented host limits (research R3).

**Constraints**:
- Copilot Studio appears only as a scope statement.
- Commercial cloud is assumed; government and sovereign cloud differences are caveats.
- Official icons only, unmodified and never committed.
- About 400–900 words per page; going over requires a `length-justification`.
- The folder name `08-integration-workflows` is kept.
- One home per topic. Section 08 links to sections 03 to 07 and 09 to 11 instead of restating them. It is the single home of the integration inventory rule and the "AI prepares, the system approves" rule.
- Third-party systems are named by category only.
- Runbooks and the Conditional Access table use placeholders, with no tenant identifiers, IP ranges, or secrets.

**Scale/Scope**:
- 11 pages in section 08 (1 rewritten, 10 new).
- 25 diagrams (11 generic, 14 product-specific).
- Minimal edits to sections 02 to 07, 09 to 11, the contributing guide, the README, and the appendix.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

Evaluated against `.specify/memory/constitution.md` v1.2.0.

| Principle / rule | Plan response | Status |
|---|---|---|
| I. Architecture first, implementation-grounded | Every pattern, runbook, and hosting element names the Microsoft capability, owner, status, and source. Examples: Copilot connectors, remote MCP servers, Work IQ API, Copilot Retrieval API, Microsoft Entra tenant restrictions and Conditional Access, Microsoft Agent 365 registries, Purview audit and DLP, the Message center API, and Azure API Management, Container Apps, Functions, and Key Vault as the organization's choice. | Pass |
| II. Visual-first, two tiers, official icons, editable sources | Each page has a Mermaid diagram and a reference-style `.drawio.svg`; the worked examples have one product diagram each; official icons only; gaps use labeled neutral shapes (research R13). | Pass |
| III. Layered, consistent views and traceability | The overview shows context and logical layers. Pattern and reference-design pages show the logical view. Hosting, network, and identity pages show the physical view. Operations and ITSM pages show operations. Terms "integration" and "custom integration component" go to the glossary. The traceability table gains integration rows. | Pass |
| IV. Secure, governed, compliant by design | Delegated identity by default. Synced connector permission rule. TLS bypass only for Microsoft 365 endpoints, with data controls in Purview and DLP. On-premises systems never exposed directly. Metadata-only logging. Hosting region in the same geography. Vendor review for vendor-hosted servers and non-Microsoft AI tools. Least privilege for automations (managed identities, administrative-unit-scoped group role, separate containment identity alerted on use). Admin consent for reverse-direction consumers only after an integration record exists. "AI prepares, the system approves". Exceptions recorded per section 04. | Pass |
| V. Scalable, phased, measurable | Multi-Geo, shared hosting platform with business-unit hosting, service levels and resilience by tier, "Integration evidence:" per stage (section 10), REL-L, REL-O, and COS-O extended (section 09). | Pass |
| Source accuracy, naming, decision records | Claims verified on Learn on 2026-11-20 ([research.md](./research.md)); decision records from DR-085 cover the North Star integration defaults, the catalog scope extension, and content placement. | Pass |
| Accessibility and confidentiality | Alt text, Steps lists, grayscale legibility; placeholders only; vendor-neutral system categories. | Pass |
| Conventional Commits and PR compliance check | Applied to commits and the PR. | Pass |

No violations. Complexity Tracking is not required.

**Post-design re-check (after Phase 1)**: Pass.
- The page contract reuses the 002 subpage and reference diagram contracts and the 003 length rule.
- The data model reuses the section 04 lifecycle stages and tier cadences for integration records instead of defining new ones.
- Microsoft requirements, North Star defaults, and the organization's choices are labeled separately in every hosting and runbook table.
- Where Microsoft documentation is silent or inconsistent, the pages say so with the verification date (research "Gaps").

## Project Structure

### Documentation (this feature)

```text
specs/007-integration-workflows/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   ├── integration-page.md        # Page contract (front matter, rules, length)
│   └── integration-artifacts.md   # Table formats: patterns, reference designs, readiness, topology, residency, network, Conditional Access, identities, workflow template, hosting design, service levels, integration record, signals, ITSM flows, containment, worked examples, evidence
├── checklists/
│   └── requirements.md
└── tasks.md                       # Created by /speckit-tasks
```

### Source Code (repository root)

```text
docs/
├── 08-integration-workflows/
│   ├── index.md                     # Rewritten overview, integration architecture, principles, reading path
│   ├── integration-patterns.md      # New: pattern catalog, decision method, preference order, grounding (US1)
│   ├── reference-designs.md         # New: seven system categories (US1)
│   ├── tenant-and-environments.md   # New: topology, environments, Multi-Geo and residency (US2)
│   ├── network-runbook.md           # New: endpoints, proxy and TLS, verification, unapproved AI app blocking (US2)
│   ├── identity-runbook.md          # New: tenant restrictions, Conditional Access reference table, named locations, identities (US2)
│   ├── workflow-design.md           # New: method, template, approvals, failure handling (US3)
│   ├── hosting-architecture.md      # New: hosting reference architecture (US4)
│   ├── integration-operations.md    # New: inventory, service levels, resilience, signals, Agent 365 and Purview (US3, US4)
│   ├── itsm-integration.md          # New: tickets, approvals, Message center intake, requests, containment (US5)
│   ├── worked-examples.md           # New: four worked examples, adaptation (US6)
│   └── diagrams/                    # 14 reference-style .drawio.svg (integration-landscape.drawio.svg deleted)
├── 02-target-architecture/index.md                      # Deferred topology and network entries resolved
├── 03-licensing-and-cost/entitlements-and-license-planning.md  # Deferred industry persona catalog resolved at example level
├── 03-licensing-and-cost/purchasing-and-bundles.md        # Microsoft 365 Multi-Geo add-on subsection
├── 04-governance-operating-model/approvals-and-exceptions.md, policy-framework.md  # Deferred entry resolved; pointer link to "AI prepares, the system approves"
├── 05-security-compliance-responsible-ai/data-protection.md, identity-and-access.md, incident-response.md  # Deferred entries resolved
├── 06-extensibility/index.md, connectors-and-actions.md, extension-types.md, maker-enablement.md, publishing-and-catalog.md, release-pipeline.md  # Deferred entries resolved or re-pointed (model selection to 11); catalog pointer link
├── 07-adoption-change/*.md                               # Industry and ticket deferred entries resolved at example level
├── 09-measurement-kpis/index.md                          # REL-L, REL-O, COS-O extended
├── 10-roadmap-maturity/index.md                          # "Integration evidence:" per stage
├── 11-continuous-evaluation/index.md                     # Message center deferred entry resolved; model selection follow-up added
├── contributing.md, README.md                            # Topic lookup, follow-up topics, section 08 purpose
└── 12-appendix/
    ├── glossary.md                  # Integration terms
    ├── source-register.md           # Section 08 sources; new ids from S-308
    ├── diagram-index.md             # D-08-01 … D-08-25
    ├── decision-log.md              # New decision records from DR-085
    ├── traceability.md              # Integration products
    └── revalidation-checklist.md    # Integration items
```

**Structure Decision**: Keep the foundation layout and folder name. Deepen section 08 with flat pages in its folder, one or more per user story, each answering one reader question (research R1). Cross-section content goes only where its single home already is (research R14).

## Complexity Tracking

No constitution violations; nothing to justify.
