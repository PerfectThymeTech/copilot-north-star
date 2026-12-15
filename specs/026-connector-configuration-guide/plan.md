# Implementation Plan: Initial Copilot Connector Configuration Guide

**Branch**: `copilot/feature-initial-copilot-connector-configuration` | **Date**: 2026-12-14 | **Spec**: [#26](./spec.md)

## Summary

Add one section 06 procedure for the first two or three connectors. Keep the pattern comparison in the existing architecture page and put defaults, diagrams, checks, rollout and operations together in the guide. The reviewer tests either source permissions or an explicitly approved employee-wide scope. Missing evidence blocks rollout in both cases.

## Technical Context

- GitHub Markdown, inline Mermaid and editable uncompressed draw.io SVG. Follow [contributing](../../docs/contributing.md); no new dependencies, service, tenant or credentials.
- Commercial cloud. One register of eleven steps, six checks and three audiences. Use the section subpage headings, a length justification if over 900 words, and registered product labels.
- Use PowerShell 7 and the existing validator for structure. Exercise security decisions with [named walkthroughs](./quickstart.md); a documentation check does not certify a real connection.

## Constitution Check

Design constraints before research and checks after design:

| Principle | How the design satisfies it |
|---|---|
| I. Enterprise architecture | Connect the pattern to an admin path, accountable role, one setting value and operational evidence. |
| II. Visual first | Both diagrams show the same left-to-right permission flow with gates, accessible text, legend, decision caption and sources. |
| III. Consistency | Reuse the extensibility and data and action planes, section 04 governance record, section 05 wave closure and sections 10–11 rollout criteria. |
| IV. Security | Require least privilege, source review, classification, Purview/DLP and residency review, audit evidence and expiring exceptions. Check answers for unattributed or unauthorized content. |
| V. Phased adoption | Gate each business unit and geography on evidence. Track useful pilot answers, adoption, permission failures and crawl cost before expanding. |

Delivery D1–D7: one issue, branch and feature directory; no implementation before human approval. Use existing CI and independent reviews. No shared harness edits or exceptions to the constitution.

## Project Structure

1. **Research**: [evidence and alternatives](./research.md) separate Microsoft behavior from local policy. Recheck connector-specific instructions before publication.
2. **Design**: [record definitions](./data-model.md) and [page contract](./contracts/guide.md) govern `docs/06-extensibility/connector-configuration-guide.md` and its `diagrams/connector-configuration-guide.drawio.svg`. The contract defines the links, appendix changes and checks in `tools/validate-docs.ps1`.
3. **Delivery after approval**: build the platform owner's setup path, then the reviewer's evidence and rollout path, then operations. Complete cross-links and run the quickstart before convergence. EP-01 needs a link to the new source check, not a separate project.

## Diagram layouts and traceability

| View | Source → setup → index → result | Requirement and check |
|---|---|---|
| D-06-19 generic | Source and service account → connection → index with item access lists → answer limited to the reader | FR-014, SC-006, V6 |
| D-06-20 product | Line-of-business system → Copilot connectors in Microsoft 365 admin center → Microsoft Graph index with ACLs → Microsoft 365 Copilot | FR-014, SC-006, V6 |

Legend for both: arrows show synced content flow. Gates between steps show source review, identity mapping, then crawl success and query verification. Caption: widen only after proving access. Explain the scope test for "Everyone" and keep live lookups out of the index.

| Capability and [architecture view](../../docs/12-appendix/traceability.md) | Requirements | Validation |
|---|---|---|
| Extensibility: select and configure | FR-001–005, FR-013, FR-016 | SC-001–003, V1 |
| Data and action: check access and scope | FR-006, FR-008–010, FR-017 | SC-004, V2–V3 |
| Governance and observability: release and operate | FR-007, FR-011–012 | V4–V5 |
| Navigation and maintenance | FR-015, FR-018 | SC-005–006, V6 |

`pwsh -File tools/validate-docs.ps1` already checks structure, links, citations, diagram metadata and icons. Add guide-specific checks for step and rationale keys, required fields, dates, source IDs, quarterly revalidation and six checklist rows. Do not extend the unrelated Copilot settings register's fixed approver list.

## Alternatives rejected

- Embedding the procedure in the long pattern comparison would bury the checklist. Vendor walkthroughs duplicate changing deployment pages.
- One universal admin role and one wizard would misstate federated availability and plugin controls. Use the narrower documented role for each action, not Global Administrator by default.
- A search miss or aggregate count cannot establish exclusion. Per-user trimming is not a meaningful test of "Everyone".
- Weekly crawls by default extend exposure. Incremental-only refresh misses permission changes, and pausing sync does not contain existing results.
- A second wave process or a new validation tool would duplicate existing controls. Keep source-specific evidence within the existing wave decision.
