# Contract: Integration Page

Applies to `docs/08-integration-workflows/index.md` and every new page in that folder. It extends the section subpage contract (`specs/002-licensing-cost-management/contracts/section-subpage.md`), the reference diagram contract (`specs/002-licensing-cost-management/contracts/reference-diagram.md`), and the length rule of `specs/003-governance-operating-model/contracts/governance-page.md`.

## Front matter

```yaml
---
title: <Page title>
section: 08-integration-workflows
status: foundation
audience: [<roles from the glossary>]
last-reviewed: YYYY-MM-DD
diagram-style: reference
length-justification: <one sentence>   # optional; only when the page exceeds 900 words
---
```

## Rules

- Same ten required headings in order as all section pages.
- Every page has at least one generic Mermaid diagram and at least one product-specific `.drawio.svg` in reference style with a `**Steps**:` list. Diagram ids `D-08-01` onward are unique across section 08 and follow reading order; the Legend lists only the icon sets and icon gaps that diagram shows.
- Every page links back to `./index.md` in Related sections. The overview contains a reading path table with the question each page answers.
- North Star default values carry the label "North Star default, adjustable" on exactly one home page; other pages link to it.
- Every hosting or tooling item where Microsoft sets no requirement is labeled "the organization's choice" (Azure services, Power Automate, Azure Logic Apps, the ITSM tool).
- Terms: "integration" (anything in the one inventory) and "custom integration component" (an MCP server, custom-engine agent, connector back end, or automation workflow the organization or a business unit builds and hosts) are used exactly as in the glossary.
- Single homes are linked, not restated: licensing, credits, and budgets (03); risk tiers, approvals, decision rights, lifecycle (04); control requirements, identity and access controls, data protection, residency commitments, incident response (05); extension types, build, release, connectors and actions, threat model, publishing and catalog, testing (06); support tiers, personas, adoption waves (07); KPI definitions (09); stage gates (10); feature evaluation and model selection (11).
- Section 08 is the single home of the integration inventory rule and the "AI prepares, the system approves" rule; the section 06 catalog page and the section 04 autonomy policy link to it.
- Every product claim cites `[S-nnn]`; preview, rolling-out, or limited items carry status and date; gaps say "not documented by Microsoft (verified <date>)".
- Runbooks and the Conditional Access reference table use placeholders in angle brackets only; no tenant identifiers, IP ranges, or secrets.
- Third-party business systems are named by category only; no vendor is a requirement.
- Copilot Studio appears only as a scope statement.

## Length

Target 400–900 words outside Diagrams and References. A page, including an edited page in another section, may exceed 900 words only with a one-sentence `length-justification`.

## Validation (automated)

All checks of `tools/validate-docs.ps1` (no validator change is required for this feature).
