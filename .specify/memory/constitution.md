<!--
Sync Impact Report
- Version change: 1.7.0 → 2.0.0 (MAJOR: backward-incompatible redefinition of D2; D1 also expands)
- Modified principles: D1. Specification Before Change. A correction that only makes published content
  meet an already approved requirement may skip its own spec, under three conditions. Before, every
  such correction needed one.
- Modified principles: D2. Humans Own Intent and Decisions. A person answered every clarify question
  and every analyze finding. Now a person answers the first clarify round and decides every CRITICAL
  and HIGH finding, and how to deliver a plan that is too large for one review. An agent may settle
  the remaining clarify questions and fix LOW and MEDIUM findings itself, within the limits that D2
  lists. It records each choice, and the approval request lists them for a person to confirm or
  overturn. Core principles I–V and D3–D7 are unchanged.
- Added sections: none
- Removed sections: none
- Rationale for D1: a one-step correction to meet an existing requirement needed the whole spec
  process (first case: issue #61, FR-008 of feature 035). This is a local rule; the template has no
  equivalent.
- Rationale for D2: every small follow-up started another round of questions and stopped the feature.
  In the template's live trial, all 23 answers took the recommended option. Approval before
  implementation and the merge stay human decisions. The template made the same change in its
  constitution 3.0.0 (PerfectThymeTech/agentic-engineering#294).
- Workflow & Quality Gates: unchanged. It names the loops and the human approval, not who answers
  each question.
- Templates requiring updates (✅ updated): the `agentic-sdd` preset's clarify and analyze commands
  and the `agentic` extension's start command and questions template (`tooling/speckit/`), and the
  files generated from them.
- Runtime guidance requiring updates (all ✅ updated):
  - `.github/copilot-instructions.md`, `.github/instructions/specs.instructions.md`, and
    `.github/agents/spec-reviewer.agent.md`;
  - for D1 also `.github/agents/review-triager.agent.md`, `.github/workflows/sdd-spec-review.md`,
    `docs/contributing.md`, and `tooling/repo/labels.txt`;
  - `REVIEW.md`, `CONTRIBUTING.md`, and `README.md`;
  - `docs/process.md`, `docs/versioning.md`, and `docs/diagrams/human-loops.md`.
- Migration impact: none for existing documents. Recorded human answers and approvals stay valid.
  Features in progress follow the new rule once their branch contains it. Idea assessments are
  unchanged: a person still answers every assessment question.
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

## Delivery Process

These principles govern how changes reach this repository, whether a person or an agent writes
them. They come from the agentic-engineering baseline, adapted to a documentation repository: the
"product" is the North Star content (`README.md`, `docs/README.md`, `docs/contributing.md`, the
numbered sections, the appendix, `docs/images/`, and `tools/`). The process itself is described in
[`docs/process.md`](../../docs/process.md). Where a delivery principle and a core principle
conflict, the core principle wins.

### D1. Specification Before Change
Every change to North Star content MUST trace back to a GitHub issue and a specification in
`specs/<NNN>-<slug>/`, where `NNN` is the zero-padded issue number. Specifications describe
**what** and **why**; plans describe **how**. Content that implements guidance missing from the
spec is a defect. Changes that don't alter North Star guidance MAY skip the spec only with the
`sdd:exempt` label and a reason in the pull request: the harness (agents, agentic workflows, and
scripts under `.github/` and `tooling/`, and the process docs that came with it), CI, dependency
bumps, and editorial fixes (typos, broken links, formatting) that change no recommendation,
decision, fact, or diagram meaning.

A correction to published North Star content MAY also skip its own spec with the `sdd:exempt`
label when all of these hold:
- the pull request links the issue that reports the error and names the approved requirement (spec
  and ID) that the content should already meet;
- it only makes the content meet that requirement; and
- it changes no requirement, scope, or recorded decision.

If any of these is in doubt, the correction needs a spec. A correction never edits another
feature's directory (D4).

### D2. Humans Own Intent and Decisions
People decide what gets written and whether it ships. Agents propose; people answer.
- A person answers every question in the first clarify round. A person also decides every CRITICAL
  and HIGH analyze finding, and how to deliver a plan that is too large for one review.
- After the first round, an agent MAY settle a remaining clarify question or fix any other LOW or
  MEDIUM finding with its own recommendation. It MUST record each one as an agent decision. It MUST
  ask a person instead when:
  - the choice would change the agreed scope or outcome, contradict a person's answer, or weaken
    security or privacy;
  - it has no recommendation it can defend; or
  - a finding comes back after its fix.
- Apart from these agent decisions, agents MUST NOT answer their own questions. They MUST NOT treat
  silence as consent.
- The clarify loop repeats until a fresh scan finds no remaining questions. The analyze loop
  repeats until a pass finds no unresolved findings. CRITICAL and HIGH findings are fixed, never
  accepted. Only a person accepts a LOW or MEDIUM risk, with a reason.
- Implementation starts only after explicit human approval, recorded in `gates.md`. The approval
  request MUST list every agent decision. Approving confirms them, and the person can overturn any
  of them instead. A maintainer decides every merge: a person merges, or an agent adds the pull
  request to the merge queue after the maintainer explicitly approved merging that pull request
  (`docs/process.md`, stage 9). Agents MUST NOT merge without that approval, use administrator
  overrides, or bypass rulesets.
- An idea assessment's verdict (`go`, `kill`, or parked) takes effect only after a person accepts
  it, as recorded in the assessment's `gates.md`. Agents MUST NOT open feature work from an
  unaccepted verdict.

### D3. Verifiable Acceptance
Every functional requirement MUST have acceptance criteria that can be checked: by
`tools/validate-docs.ps1` where the rule is mechanical (structure, links, citations, diagram
metadata, icons), and otherwise by a named review check against this constitution. Validator rules
that encode new criteria are written with the content and MUST fail without it. A feature is done
only when `/speckit-converge` reports `Converged`, all tasks are checked, and CI is green.

### D4. One Issue, One Feature, One Branch, One Pull Request
- A feature's artifacts live only in its own `specs/<NNN>-<slug>/` directory. Never edit another
  feature's directory.
- An idea assessment's artifacts live only in its own `.specify/assessments/<NNN>-<slug>/`
  directory. Assessment pull requests carry evidence only: no North Star content and no feature
  specs.
- Feature numbers come from issue numbers (or timestamps), never from sequential counters. The
  features `specs/001-*` to `specs/015-*` predate this rule and keep their numbers.
- Changes to shared assets (this constitution, the rest of `.specify/`, `tooling/`, `.github/`) go
  through their own pull requests, not as side effects of a feature or an assessment.
- Large features are split into sub-issues that merge independently.

### D5. Separation of Duties
The agent that writes a change never reviews it. Every pull request gets Copilot code review, the
spec-conformance reviewer (a separate agent that checks the change against `spec.md`, `plan.md`,
`tasks.md`, and this constitution), and deterministic CI checks, including `SDD gates`, which
reads `gates.md`, and `Project checks`, which runs the validator. Reviewer findings are fixed, or a
human explicitly dismisses them with a reason. One exception: after its single batch of fixes,
review triage may record an agent reviewer's finding as a follow-up. The pull request must list
that finding, so the maintainer who decides the merge sees it. The exception never covers a
person's comment, or a finding that reports a wrong result (including a wrong merge or review
decision), a security hole, or a broken main flow.

### D6. Secure Supply Chain
Use Agents secrets and variables for agent sessions and Actions secrets for workflows, with
least-privilege tokens and permissions. Dependencies are pinned to released versions, and GitHub
Actions are pinned to full commit SHAs; both are updated only through reviewed pull requests, such
as the ones Dependabot opens. Text from people without write access is untrusted input for agents.

### D7. Simplicity and Traceability
Choose the simplest design that meets the spec, and record each rejected alternative in `plan.md`
with the reason. Commit messages follow the Conventional Commits rule in Workflow & Quality Gates
and end with a `Refs #<issue>` footer when there is an issue, so the history maps content to
intent.

**Tooling**: content is Markdown and draw.io SVG (Principle II); the validator needs PowerShell 7;
harness scripts use Bash and Python 3 (standard library only). Each `plan.md` names the validator
checks it adds or relies on.

## Workflow & Quality Gates

- Work follows Spec-Driven Development: specification → clarify loop → plan → tasks → analyze loop
  and human approval → implementation → converge, with the constitution consulted at each gate and
  the gate state recorded in `specs/<feature>/gates.md` (Delivery Process D1–D7). The `SDD gates`
  check blocks a merge until every gate has passed.
- A specification or plan MUST NOT be approved unless it includes the diagrams required by
  Principle II and a traceability view required by Principle III.
- All commit messages MUST follow the Conventional Commits style `type(scope): description`
  (for example `docs(architecture): add logical view for Cowork`) and MUST NOT use any other
  commit message convention. This rule applies to every repository, not only this one. Pull
  request titles follow the same style, because squash merges use them as the commit title.
- Each pull request MUST include a compliance check against the five core principles; deviations
  MUST be justified in the pull request description.
- Reviews MUST confirm: diagram sources present, icons from official Microsoft icon sources or
  recorded as logo exceptions, claims cited, security and governance sections complete, and
  adoption metrics defined.
- Stale content (older than the latest major Microsoft 365 Copilot or Cowork release it describes)
  MUST be flagged for revalidation.

## Governance

This constitution supersedes all other practices and conventions in this repository. Amendments
MUST be proposed via a dedicated pull request that carries the `constitution` label, include a
Sync Impact Report, state the rationale and migration impact on existing documents, and be
approved by at least one repository maintainer before merge.

Versioning follows semantic versioning: MAJOR for backward-incompatible removals or redefinitions
of principles or governance; MINOR for new principles or sections, or materially expanded
guidance; PATCH for clarifications and non-semantic wording fixes.

Compliance is reviewed on every pull request and at least once per quarter for the full document
set. Complexity and deviations MUST be justified in writing. Runtime guidance for agents and
contributors lives in `.github/` and `.specify/`; where it conflicts with this constitution, the
constitution wins.

**Version**: 2.0.0 | **Ratified**: 2026-11-13 | **Last Amended**: 2026-12-25
