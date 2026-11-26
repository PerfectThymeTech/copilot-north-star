# Contract: Architecture Page

Applies to `docs/02-target-architecture/index.md` and the seven view pages in that folder. It extends the section subpage contract (`specs/002-licensing-cost-management/contracts/section-subpage.md`), the reference diagram contract (`specs/002-licensing-cost-management/contracts/reference-diagram.md`), and the length rule of `specs/003-governance-operating-model/contracts/governance-page.md`.

## Front matter

```yaml
---
title: <Page title>
section: 02-target-architecture
status: foundation
audience: [<roles from the glossary>]
last-reviewed: YYYY-MM-DD
diagram-style: reference
length-justification: <one sentence>   # optional; only when the page exceeds 900 words
---
```

The overview's title stays "Target architecture". Audiences come from the glossary roles; the overview includes the enterprise architect, the platform owner, the security and compliance reviewer, the program lead, and the executive sponsor.

## Pages

| File | Title |
|---|---|
| `index.md` | Target architecture |
| `context-and-capabilities.md` | Context and capabilities |
| `logical-architecture.md` | Logical architecture |
| `solution-architecture.md` | Solution architecture |
| `integrations.md` | Integrations |
| `dependencies-and-maturity.md` | Dependencies and maturity |
| `data-identity-security-flows.md` | Data, identity, and security flows |
| `operations-governance-adoption.md` | Operations, governance, and adoption |

## Rules

- **Headings**: the ten required headings in order: Summary, Purpose and audience, Key considerations, Recommendations, Diagrams, Security, governance, and measurement implications, Known limitations and status, Deferred detail, Related sections, References.
- **Diagrams**:
  - Every page has one generic Mermaid diagram and one product-specific `.drawio.svg` in reference style with a `**Steps**:` list; the overview has a second product-specific diagram, D-02-17.
  - Ids D-02-01 to D-02-16 follow reading order (research R13) and are unique; D-02-17 is appended (implementation request 2026-11-26).
  - Each Legend lists only the icon sets and icon gaps that diagram shows.
- **Overview page**: the overview contains:
  - the platform summary;
  - the seven components at a glance (one line each);
  - the poster D-02-02 and the North Star enterprise architecture D-02-17 as its product-specific diagrams;
  - the hero illustration;
  - a reading path table with the question each section 02 page answers;
  - a "Where the detail lives" table ("Question | Section") routing to sections 03 to 11;
  - a role table.

  Every view page links back to `./index.md` in Related sections.
- **Component and building block names**:
  - The seven component names are used exactly (research R2).
  - Building block names come from the catalog on `logical-architecture.md` and are used identically on every page and diagram. They use the owning section's terms; a combined name built from them is allowed (analysis decision 2026-11-26).
- **Single homes are linked, not restated**:
  - Nothing is restated from the homes in sections 03 to 11: configuration steps, thresholds, targets, decision rights, risk tier rules, stage criteria, KPI definitions, prices, or procedures.
  - A building block row links its one owning page.
  - Program functions name their cadences only where needed to identify them.
- **Section 01**: guiding principles are linked, not restated; section 02 does not depend on section 01's current text.
- **Sources and status**:
  - Every product claim cites `[S-nnn]`.
  - Preview, Frontier, or changing items carry status and date.
  - Gaps say "not documented by Microsoft (verified <date>)".
  - Inconsistencies between Microsoft pages are stated (research "Inconsistencies").
- **Licensing**: named by plan (Microsoft 365 E5, Microsoft 365 Copilot, Microsoft Agent 365 or Microsoft 365 E7, Copilot Credits) and linked to section 03; no prices.
- **Tenancy**: a single production tenant (Microsoft 365 Multi-Geo or the EU Data Boundary); multiple tenants are not mentioned.
- **Scope and confidentiality**:
  - Copilot Studio appears only as a scope label.
  - Third-party systems are named by category only.
  - Tools where Microsoft sets no requirement are labeled "the organization's choice".
  - No customer data, tenant identifiers, real dates, personal data, or secrets; examples use placeholders.
- **Deferred detail**: every page has at least one `Deferred:` entry naming where it would be added, pointing to `12-appendix` (for example government and sovereign cloud architecture variants) or to "an organization-specific annex, outside the North Star" (for example the organization's building block choices, hosting configuration, or sizing). The foundation entry "Component-level reference designs and sizing" is resolved and re-pointed to sections 08 and 03 (FR-016).
- **Illustrations**:
  - Used only on the four pages in research R14.
  - Referenced as `![<alt text>](./images/<name>.svg)` under Key considerations, not under Diagrams.
  - Captioned "Illustrative; the diagrams on this page are authoritative".
  - One SVG per illustration, which is both the editable source and the displayed image (no separate export); the background is embedded as a JPEG about 1200 pixels wide, keeping the SVG at or below about 400 KB (analysis decision 2026-11-26).
- **Glossary terms**: the canonical terms are used exactly as in the glossary: building block, program function, Microsoft-connected services, AI outside the platform, spending policy, Copilot Credit, Frontier, Frontier subset, Work IQ, Copilot connector, MCP server, plugin, skill, sensitivity label, maturity stage, risk tier.

## Length

The target is 400–900 words outside Diagrams and References. A page may exceed 900 words only with a one-sentence `length-justification`. `logical-architecture.md` (the catalog), `solution-architecture.md` (the quality attributes), and `data-identity-security-flows.md` are expected to need one. A cross-section page that crosses 900 words after an edit is shortened or justified.

## Validation (automated)

All checks of `tools/validate-docs.ps1`. No validator change is required for this feature; illustrations are plain image links outside the Diagrams heading.
