# Quickstart: Validate Extensibility

**Plan**: [plan.md](./plan.md) | **Contracts**: [extensibility-page.md](./contracts/extensibility-page.md), [extensibility-artifacts.md](./contracts/extensibility-artifacts.md) | **Data model**: [data-model.md](./data-model.md)

## Prerequisites

- PowerShell 7+ at the repository root on branch `005-extensibility`.
- Official icon sets extracted to the ignored `docs/assets/icons/` (only needed to regenerate diagrams).

## 1. Automated validation

```powershell
pwsh -File tools/validate-docs.ps1
```

**Expected**: `PASS`.
- No uncited or unknown source ids.
- Every diagram id D-06-01 to D-06-18 is in the diagram index.
- Every page has a "Deferred:" entry.
- Any page over 900 words carries a `length-justification` (WARN without it).

## 2. Structural checks

| Check | Expected |
|---|---|
| Section 06 contains `index.md` plus the eight pages listed in [plan.md](./plan.md) | 9 pages, each with the front matter of [extensibility-page.md](./contracts/extensibility-page.md) |
| Each page has a Mermaid diagram and a `.drawio.svg` with a `**Steps**:` list | 18 diagrams; old D-06-01 to D-06-03 replaced and `extension-landscape.drawio.svg` deleted; no broken image links |
| North Star defaults from the clarifications and analysis | Each labeled "North Star default, adjustable" on exactly one home page |
| Copilot Studio | Mentioned only as a scope statement |
| Learn conflicts (Work IQ Dev Tools status, federated write tools, Agent Builder naming) | Stated with the verification date and a revalidation checklist item |

## 3. Reader tests

Run each test with a reader who has not seen the drafts. Record pass or fail in the PR description.

| Test | Scenario | Pass when |
|---|---|---|
| SC-001 | Give 10 sample requests (for example "summarize tickets from our ServiceNow", "reusable proposal format", "HR policy Q&A agent", "own model with custom orchestration") | Reader picks the expected extension type and host for at least 9 in under 15 minutes with [extension-types.md](../../docs/06-extensibility/extension-types.md) |
| SC-002 | Plan a Medium-tier Cowork plugin with two skills and a remote MCP server | In under 30 minutes, the plan names folder layout, manifest version, environments, pipeline stages, and evidence (including approver link to 04 and rollback step) |
| SC-003 | Assess a sample plugin with a third-party remote MCP server | In under 45 minutes, reviewer lists at least five threats with mitigations and completes the vendor review questionnaire |
| SC-004 | Trace one extension from approval through publication, update, and retirement | Platform owner names the control at each step (publishing path, catalog record, admin availability setting, update and rollback, notice period, removal) using only [publishing-and-catalog.md](../../docs/06-extensibility/publishing-and-catalog.md) |
| SC-005 | Prepare release readiness for a High-tier declarative agent | Reader lists the minimum tests for the tier (including red-team) and at least four post-release signals with their source |
| SC-006 | Source check | Every product and licensing claim in section 06 cites a register source with a verification date; every preview or changing claim is labeled |
| SC-007 | Conventions check | Automated validation passes and the structural checks above hold for all 9 pages |
| SC-008 | The five sample questions in the spec ("skill or plugin?", "how do we release a plugin?", "how do we connect a line-of-business system?", "where do users find approved extensions?", "when must an extension be recertified?") | Right page found from the section overview within 5 minutes |
| SC-009 | Deferred entries | Threat model, red-team, vendor review, plugin CI/CD and manifest, and build and publish mechanics entries in sections 05, 06, and 08 are resolved or re-pointed; `grep "06-extensibility"` finds no orphaned deferred entry |
| SC-010 | Roadmap | Section 10 shows an "Extensibility evidence:" clause (3–12 words) per stage, and section 06 explains how to produce each item; section 09 REU-L and REU-O mention catalog coverage and reuse |

## 4. Diagram review

- Open each `.drawio.svg` in GitHub preview: white canvas, titled boundary boxes, official icons with product names, numbered steps matching the Steps list.
- Neutral shapes are used only for the icon gaps listed in research R11, and each is listed in the Legend.
- Grayscale legibility: step numbers and labels remain readable.
