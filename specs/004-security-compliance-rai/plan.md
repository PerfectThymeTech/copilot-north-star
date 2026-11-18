# Implementation Plan: Security, Compliance, and Responsible AI

**Branch**: `004-security-compliance-rai` | **Date**: 2026-11-18 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/004-security-compliance-rai/spec.md`

## Summary

Deepen section 05 into the single home for how Microsoft 365 Copilot and Copilot Cowork are secured, kept compliant, and used responsibly:
- Rewrite the section overview with a reading path, the baseline license note, and a combined Zero Trust and Copilot controls mapping.
- Add nine pages:
  - control baseline
  - identity and access
  - agent and extension security
  - data protection
  - oversharing remediation
  - threat protection
  - incident response
  - compliance and privacy
  - responsible AI

Every page carries a generic Mermaid diagram and a product-specific diagram in the reference-architecture style of sections 03 and 04 (20 diagrams, D-05-01 to D-05-20). Product diagrams use official Microsoft Entra, Azure (Conditional Access, Entra ID Protection, Intune, Microsoft Sentinel), Microsoft 365 generic, and Microsoft Agent 365 icons. Microsoft Purview and Microsoft Defender XDR have no official icon and use labeled neutral shapes.

The baseline assumes Microsoft 365 E5 plus Microsoft 365 Copilot (Premium); each E5-only or extra-license control names an E3 fallback. North Star defaults from the clarifications are labeled "North Star default, adjustable":
- incident targets;
- device access;
- data-handling settings;
- the oversharing wave closure criterion;
- the labeling baseline;
- assessment depth by tier.

Cross-section edits stay minimal:
- extended SEC-L and SEC-O definitions in section 09;
- a "Security evidence:" clause per stage in section 10;
- re-pointed deferred entries in sections 03, 04, and 08;
- one factual correction in section 04 (DSPM custom assessments are not preview).

No validator change is needed (see [research.md](./research.md)).

## Technical Context

**Language/Version**: Markdown (GFM), Mermaid, draw.io (`.drawio.svg`, uncompressed XML), PowerShell 7+ for validation

**Primary Dependencies**: None at runtime. Authoring aids: the draw.io VS Code extension and the session-local reference diagram helper (`gen_reference.py`, not committed)

**Storage**: Files in the Git repository; icon sets in the ignored `docs/assets/icons/`

**Testing**: `tools/validate-docs.ps1` (unchanged) plus the reader tests in [quickstart.md](./quickstart.md)

**Target Platform**: GitHub rendering of Markdown, Mermaid, and SVG

**Project Type**: Documentation set

**Performance Goals**: N/A. Reader goals from the spec:
- SC-001: pilot baseline in 60 minutes
- SC-003: 7 of 8 threats mapped
- SC-005: impact assessment outline in 30 minutes
- SC-008: right page found in 5 minutes

**Constraints**:
- Copilot Studio appears only as a scope statement.
- Commercial cloud is assumed.
- Official icons only, unmodified and never committed.
- About 400–900 words per page; going over requires a `length-justification` (also allowed for edited pages in other sections).
- One home per topic: decisions and tiers in 04, licensing in 03.
- Regulatory content is examples only, not legal advice.

**Scale/Scope**:
- 10 pages in section 05 (1 rewritten, 9 new).
- 20 diagrams (10 generic, 10 product-specific).
- Minimal edits to sections 03, 04, 08, 09, 10 and the appendix.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

Evaluated against `.specify/memory/constitution.md` v1.2.0.

| Principle / rule | Plan response | Status |
|---|---|---|
| I. Architecture first, implementation-grounded | Every control names the enforcing Microsoft capability, owner, tier, stage, license, and status; containment uses only documented admin actions. | Pass |
| II. Visual-first, two tiers, official icons, editable sources | Each page has a Mermaid and a reference-style `.drawio.svg`. Only official icons are used; Purview and Defender XDR gaps use labeled neutral shapes (research R12). | Pass |
| III. Layered, consistent views and traceability | New terms go to the glossary (security control baseline, compensating control, AI incident, prompt injection, jailbreak, shadow AI, responsible AI impact assessment). Control plane, Data and action plane, and Observability traceability rows updated; no new components. | Pass |
| IV. Secure, governed, compliant by design | This feature is the security layer: least privilege, Conditional Access with compliant devices, data protection, audit and retention, incident response, compensating controls for documented gaps, responsible AI by tier. | Pass |
| V. Scalable, phased, measurable | Controls carry a maturity stage; "Security evidence:" per stage gate (section 10); SEC-L and SEC-O extended (section 09). Concise recommendations per page. | Pass |
| Source accuracy, naming, decision records | Claims verified on Learn on 2026-11-18 ([research.md](./research.md)) and cited with dates. Decision records cover the E5 baseline, North Star security defaults, the data-handling stance versus Microsoft defaults, the Conditional Access targeting change, the DSPM correction, and the source id overflow. | Pass |
| Accessibility and confidentiality | Alt text, Steps lists, grayscale legibility; no customer or tenant data; no legal advice. | Pass |
| Conventional Commits and PR compliance check | Applied to commits and the PR. | Pass |

No violations. Complexity Tracking is not required.

**Post-design re-check (after Phase 1)**: Pass.
- The page contract reuses the 002 subpage and reference diagram contracts and the 003 length rule.
- The data model keeps one owner per control and links tiers and approvers to section 04 instead of restating them.
- Microsoft defaults that differ from the North Star defaults (Cowork browsing off; Anthropic off in EU, EFTA, and UK) are stated explicitly, so readers can see the deviation and its rationale.

## Project Structure

### Documentation (this feature)

```text
specs/004-security-compliance-rai/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   ├── security-page.md        # Page contract (front matter, rules, length)
│   └── security-artifacts.md   # Table formats: baseline, tiers, defaults, wave, gaps, threats, incidents, compliance, RAI
├── checklists/
│   └── requirements.md
└── tasks.md                    # Created by /speckit-tasks
```

### Source Code (repository root)

```text
docs/
├── 05-security-compliance-responsible-ai/
│   ├── index.md                          # Rewritten overview, reading path, license note, Zero Trust and Copilot controls mapping
│   ├── control-baseline.md               # New: baseline by layer, tier control sets, default settings, regulated business unit pattern
│   ├── identity-and-access.md            # New: Conditional Access default, devices, Cowork browser, consent, admin roles
│   ├── agent-and-extension-security.md   # New: security checks per tier, Entra Agent ID, plugin and MCP controls, boundary
│   ├── data-protection.md                # New: labels and encryption, labeling baseline, DLP, Cowork gaps, shadow AI
│   ├── oversharing-remediation.md        # New: wave process, closure criterion, worked example
│   ├── threat-protection.md              # New: built-in protections, threat scenarios, detection capabilities
│   ├── incident-response.md              # New: severities, targets, containment actions, investigation, lessons learned
│   ├── compliance-and-privacy.md         # New: audit, retention, eDiscovery, residency, data-handling settings, regulatory mapping
│   ├── responsible-ai.md                 # New: principles, shared responsibility, assessment by tier, human oversight, monitoring
│   └── diagrams/                         # 10 reference-style .drawio.svg (protection-flow.drawio.svg replaced)
├── 03-licensing-and-cost/spending-policy-patterns.md       # Deferred entry re-pointed to control-baseline.md
├── 04-governance-operating-model/*.md                      # "Control configuration detail" entries re-pointed; DSPM preview correction
├── 08-integration-workflows/index.md                       # Runbook deferred entry re-pointed to 08
├── 09-measurement-kpis/index.md                            # SEC-L and SEC-O extended
├── 10-roadmap-maturity/index.md                            # "Security evidence:" per stage; control wording aligned
├── contributing.md, README.md                              # Topic lookup, follow-up topics, section 05 purpose
└── 12-appendix/
    ├── glossary.md                       # Security terms
    ├── source-register.md                # S-102, S-111 to S-120, S-225 onward
    ├── diagram-index.md                  # D-05-01 … D-05-20
    ├── decision-log.md                   # New decision records from DR-057
    ├── traceability.md                   # Products for Control plane, Data and action plane, Observability
    └── revalidation-checklist.md         # Security items
```

**Structure Decision**: Keep the foundation layout. Deepen section 05 with flat pages in its folder, one or two per user story (research R1). Cross-section content goes only where its single home already is (research R13).

## Complexity Tracking

No constitution violations; nothing to justify.
