# Quickstart: Validate Integration and Workflows

**Plan**: [plan.md](./plan.md) | **Contracts**: [integration-page.md](./contracts/integration-page.md), [integration-artifacts.md](./contracts/integration-artifacts.md) | **Data model**: [data-model.md](./data-model.md)

## Prerequisites

- PowerShell 7+ at the repository root on branch `007-integration-workflows`.
- Official icon sets extracted to the ignored `docs/assets/icons/` (only needed to regenerate diagrams).

## 1. Automated validation

```powershell
pwsh -File tools/validate-docs.ps1
```

**Expected**: `PASSED` with 0 failures.
- No uncited or unknown source ids; only cited ids from S-308 to S-384 are registered.
- Every diagram id D-08-01 to D-08-25 is in the diagram index.
- Every page has a "Deferred:" entry.
- Any page over 900 words carries a `length-justification` (WARN without it).

## 2. Structural checks

| Check | Expected |
|---|---|
| Section 08 pages | `index.md` plus the ten pages listed in [plan.md](./plan.md), each with the front matter of [integration-page.md](./contracts/integration-page.md) |
| Diagrams | Each page has a Mermaid diagram and a `.drawio.svg` with a `**Steps**:` list; the worked examples page has four product diagrams; 25 diagrams in total; `integration-landscape.drawio.svg` deleted; no broken image links |
| North Star defaults | Each labeled "North Star default, adjustable" on exactly one home page: preference order, synced connector rule, reverse direction, multi-agent hand-offs, scoped test audience, Multi-Geo with EU Data Boundary precedence, TLS bypass, "AI prepares, the system approves", High-tier template, hosting model, vendor-hosted direct connection, on-premises access, hosting region, logging, service levels, resilience, one inventory, Message center intake, access, license, and credit requests, containment automation, automation identities |
| Organization's choice | Azure services, Power Automate, Azure Logic Apps, the ITSM tool, tenant restrictions option, and cost attribution are labeled the organization's choice |
| Terms | "integration" and "custom integration component" used as defined in the glossary; no synonyms such as "custom component" |
| Single homes | Section 08 links to 03 (licensing), 04 (tiers, approvals, lifecycle), 05 (controls), 06 (build, release, catalog), 07 (support, personas, waves), 09 (KPIs), 10 (gates), 11 (evaluation, model selection) instead of restating them |
| Section 03 Multi-Geo | `docs/03-licensing-and-cost/purchasing-and-bundles.md` has a short Microsoft 365 Multi-Geo add-on subsection citing [S-318] and linking the section 08 default |
| Pointer links | The section 06 catalog page links to the integration inventory rule; the section 04 autonomy policy links to "AI prepares, the system approves"; a decision record covers the catalog scope extension |
| Status labels | Preview, beta, and rolling-out items (for example Retrieval API pay-as-you-go, Work IQ MCP `retrieve`, tenant restrictions data plane, beta Graph APIs with Microsoft's production note) carry status and date; gaps say "not documented by Microsoft (verified 2026-11-20)" |
| Placeholders | Runbooks and the Conditional Access table use angle-bracket placeholders only; no tenant identifiers, IP ranges, or secrets |
| Vendors | Third-party business systems by category only |
| Copilot Studio | Mentioned only as a scope statement |

## 3. Reader tests

Run each test with a reader who has not seen the drafts. Record pass or fail in the PR description.

| Test | Scenario | Pass when |
|---|---|---|
| SC-001 | Five workflows: read customer account data, update an order, search a policy library, summarize a meeting, assemble a bid pack across apps | In under 20 minutes, using only [integration-patterns.md](../../docs/08-integration-workflows/integration-patterns.md), the reader names pattern, identity model, extension type, and risk tier link for all five, and applies the preference order |
| SC-002 | A new office in another country | In under 30 minutes, following the order on the section overview, the reader completes the readiness checklists on `tenant-and-environments.md`, `network-runbook.md`, and `identity-runbook.md`, with an owner and single home per item. This includes the Multi-Geo and EU Data Boundary decision and the tenant restrictions option |
| SC-003 | Supplier onboarding (writes a vendor record in the ERP system) | In under 45 minutes, the template from [workflow-design.md](../../docs/08-integration-workflows/workflow-design.md) yields steps, AI role, approval points (the ERP write is a draft approved in the ERP system), failure handling, audit evidence, and owner |
| SC-004 | An MCP server exposing an internal API used by a High-tier, business-critical workflow | In under 30 minutes, the hosting design names gateway, compute, identity (on-behalf-of), secrets, networking, region, resilience (second region), logging (metadata only), and environments. Each item is correctly labeled Microsoft requirement, North Star default, or organization's choice |
| SC-005 | Three events: a Message center post about Cowork, a Cowork access request, a suspected agent misuse at Critical severity | The reader names the ITSM flow, owner, destination section, and automation level (including which containment paths are automatic and which are beta) for all three |
| SC-006 | Industry and persona: a utility (facilities technician) and an insurer (compliance officer) | In under 10 minutes, the reader finds the closest worked example and lists its pattern, controls, and KPIs |
| SC-007 | Source check | Every product and licensing claim in section 08 cites a register source with a verification date; every preview, beta, or changing claim is labeled |
| SC-008 | Conventions check | Automated validation passes and the structural checks above hold for all 11 pages |
| SC-009 | Five questions: "Which pattern connects our CRM?", "Which endpoints must the proxy allow?", "Where do humans approve in a Cowork workflow?", "How do we host an MCP server?", "How does a Message center post reach evaluation?" | Right page found from the section overview within 5 minutes |
| SC-010 | Deferred entries | Entries in sections 02 to 08 and 11 that pointed to section 08 are resolved or re-pointed (model selection to 11); the contributing follow-up table matches; no deferred entry points to section 08 without a matching page |
| SC-011 | Roadmap | Section 10 shows an "Integration evidence:" clause (3–12 words) per stage, and the evidence table on [index.md](../../docs/08-integration-workflows/index.md) explains how to produce each item; section 09 REL-L, REL-O, and COS-O mention integrations |

## 4. Diagram review

- Open each `.drawio.svg` in GitHub preview: white canvas, titled boundary boxes, official icons with product names, numbered steps matching the Steps list.
- Neutral shapes are used only for the icon gaps listed in research R13, and each is listed in the Legend.
- Grayscale legibility: step numbers and labels remain readable.
- Hosting and network diagrams show the trust boundaries: the Microsoft 365 service boundary, the organization's Azure subscription, on-premises, and vendor services.
