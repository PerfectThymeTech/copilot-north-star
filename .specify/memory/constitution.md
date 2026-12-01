<!--
Sync Impact Report
- Version change: 1.3.0 → 1.4.0 (MINOR: materially expanded guidance in Principle II)
- Modified principles: II. Visual-First Communication. Four changes:
  - Microsoft's maintained icon libraries are official icon sources;
  - the logo exception adds family logos;
  - the logo exception adds third-party logo symbols where vendor guidelines allow;
  - the product-specific tier uses official product icons where they exist, and otherwise the
    icon register's logo or glyph.
- Modified sections: Workflow & Quality Gates. The review rule's icon wording changes.
- Added sections: none
- Removed sections: none
- Templates requiring updates: none ✅
- Runtime guidance requiring updates: docs/contributing.md "Icons" convention, rewritten for the
  relaxed rule and the icon register ✅ updated (specs/014-icon-coverage)
- Migration impact:
  - all product-specific diagrams follow the icon register;
  - placeholders become icons;
  - existing icons are aligned;
  - logo exceptions are recorded in DR-142;
  - the validator enforces the register (specs/014-icon-coverage).
- Follow-up TODOs: none
-->
# Copilot North Star Constitution

This repository defines the North Star architecture and adoption plan for Microsoft 365 Copilot
and Cowork. All specifications, plans, tasks, and deliverables produced here are authored from the
perspective of an enterprise lead architect: overarching in vision, rigorous in detail, and
explicit about how each capability is implemented at scale.

## Core Principles

### I. Enterprise Architecture First, Implementation-Grounded
Every deliverable MUST connect the overarching enterprise architecture (vision, capabilities,
principles, target state) to concrete implementation guidance (services, configuration, identity,
data, networking, governance, operations). A design that stays at the conceptual level without
stating how it is realized at scale MUST NOT be accepted as complete. Every concept MUST name the
Microsoft 365, Copilot, Cowork, Entra, Purview, Azure, or Power Platform capability that realizes it.
Rationale: the North Star is only useful if teams can move from strategy to execution without
re-deriving the design.

### II. Visual-First Communication (NON-NEGOTIABLE)
Every architecture, flow, and adoption topic MUST be accompanied by at least one diagram. Two
diagram tiers are required:
- **Generic (vendor-neutral) designs**: logical and conceptual views using neutral shapes and
  labels, suitable for any audience.
- **Product-specific designs**: physical and solution views that use official product icons for
  each named Microsoft service or component where one exists, and otherwise the logo or glyph the
  icon register assigns.

Diagrams MUST be stored as editable text-based sources (for example Mermaid or draw.io XML) next to
any exported image, and MUST have a title, legend, and a caption stating what decision they
support. Icons MUST come from official Microsoft icon sources and MUST NOT be redrawn, recolored,
cropped, or distorted. Official Microsoft icon sources are Microsoft's published architecture icon
sets and its maintained icon libraries, the Microsoft 365 architecture glyphs and Fluent UI System
Icons. **Logo exception**: where no official Microsoft icon set contains an icon for a named
Microsoft product, that product's official logo, as served by Microsoft on a Microsoft website, MAY
be used unmodified; where the product has no icon or logo of its own, its product family's official
logo MAY stand in for it, with the product's name beside it. A named third-party product or vendor
MAY be shown with its official logo symbol, without wordmark, from the vendor's own brand or press
resources, where the vendor's published guidelines allow such use, with an attribution to its owner
and without implying endorsement. Each logo exception MUST be recorded in a decision record with its
source, owner, and expiry, MUST be re-checked at each quarterly compliance review, and MUST be
replaced once an official icon is published. Rationale: visuals align stakeholders
quickly; two tiers serve both strategy and engineering audiences.

### III. Layered and Consistent Architecture Views
Designs MUST be presented in consistent layers so readers can traverse from context to detail:
1. Context and business capabilities
2. Logical architecture (components, responsibilities, trust boundaries)
3. Physical/solution architecture (products, SKUs, regions, tenancy, integration)
4. Data, identity, and security flows
5. Operations, governance, and adoption

Each layer MUST reuse the same component names and identifiers as the layers above and below it.
Any new component MUST be traceable to a capability and a requirement. Rationale: consistency
prevents divergent designs and makes impact analysis possible.

### IV. Secure, Governed, and Compliant by Design
Every design MUST explicitly address identity and access (Microsoft Entra), data protection and
classification (Microsoft Purview, sensitivity labels, DLP), oversharing and permissions hygiene,
responsible AI, auditability, and regulatory/data-residency constraints before it is considered
complete. Zero Trust and least privilege MUST be the default posture. Any exception MUST be recorded
with an owner, rationale, and expiry. Rationale: Copilot and Cowork operate on organizational data;
trust is a precondition for adoption.

### V. Scalable, Phased, and Measurable Adoption
Architecture and adoption plans MUST be designed for enterprise scale (multi-geo, multi-business
unit, large user populations) and delivered in phases with explicit entry/exit criteria, owners,
dependencies, and success metrics (adoption, value, risk, cost). Recommendations MUST be concise
and focused on the core recommendation; assumptions, trade-offs, alternatives considered, and
licensing/cost implications SHOULD be noted briefly inline only where they are material.
Rationale: scale and measurability turn a North Star from aspiration into a managed program.

## Architecture Deliverable Standards

- **Source accuracy**: Product capabilities, names, licensing, and availability MUST be verified
  against current official Microsoft documentation and cited. Unverified or preview features MUST
  be labeled as such, with the verification date.
- **Naming and terminology**: Official product names MUST be used consistently; a glossary MUST be
  maintained for terms specific to this architecture.
- **Decision records**: Significant architecture decisions MUST be captured as decision records
  (context, options, decision, consequences) and referenced from the relevant diagrams and documents.
- **Reference material**: Source documents live under `docs/`; external reference material (such as
  `docs/reference/`) MUST be treated as input, not as authoritative over this constitution.
- **Format**: Documents MUST be Markdown with relative links; diagrams follow Principle II.
- **Accessibility**: Diagrams MUST remain legible in grayscale and MUST have alt text or an
  equivalent textual description.
- **Confidentiality**: No secrets, tenant identifiers, customer data, or non-public information may
  be committed.

## Workflow & Quality Gates

- Work follows Spec-Driven Development: specification → plan → tasks → implementation, with the
  constitution consulted at each gate.
- A specification or plan MUST NOT be approved unless it includes the diagrams required by
  Principle II and a traceability view required by Principle III.
- All commit messages MUST follow the Conventional Commits style `type(scope): description`
  (for example `docs(architecture): add logical view for Cowork`) and MUST NOT use any other
  commit message convention. This rule applies to every repository, not only this one.
- Each pull request MUST include a compliance check against the five core principles; deviations
  MUST be justified in the pull request description.
- Reviews MUST confirm: diagram sources present, icons from official Microsoft icon sources or
  recorded as logo exceptions, claims cited, security and governance sections complete, and
  adoption metrics defined.
- Stale content (older than the latest major Microsoft 365 Copilot or Cowork release it describes)
  MUST be flagged for revalidation.

## Governance

This constitution supersedes all other practices and conventions in this repository. Amendments
MUST be proposed via pull request, include a Sync Impact Report, state the rationale and migration
impact on existing documents, and be approved by at least one repository maintainer before merge.

Versioning follows semantic versioning: MAJOR for backward-incompatible removals or redefinitions
of principles or governance; MINOR for new principles or sections, or materially expanded
guidance; PATCH for clarifications and non-semantic wording fixes.

Compliance is reviewed on every pull request and at least once per quarter for the full document
set. Complexity and deviations MUST be justified in writing. Runtime guidance for agents and
contributors lives in `.github/` and `.specify/`; where it conflicts with this constitution, the
constitution wins.

**Version**: 1.4.0 | **Ratified**: 2026-11-13 | **Last Amended**: 2026-11-30
