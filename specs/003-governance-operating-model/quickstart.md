# Quickstart: Validate the Governance Operating Model

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md)

## Prerequisites

- PowerShell 7 or later
- Local official icon sets in `docs/assets/icons/` (ignored by Git)
- draw.io VS Code extension for editing diagrams

## 1. Automated checks

```powershell
pwsh -File tools/validate-docs.ps1
```

Expected: 0 failures and 0 warnings. Pages above 900 words appear only as accepted NOTEs with a justification ([contracts/governance-page.md](./contracts/governance-page.md)). In particular:

- all nine pages in `docs/04-governance-operating-model/` pass the section-page contract;
- each page has a generic and a reference-style product-specific diagram with a Steps list;
- D-04-01 to D-04-18 are each listed once in the diagram index;
- `business-unit governance lead` is a glossary role and valid as an audience value;
- `git ls-files docs/assets` prints nothing.

## 2. Reader tests

1. **SC-008**: from `docs/04-governance-operating-model/index.md`, find the right page for: who approves a plugin; what risk tier is this; how do we handle an ownerless agent; who decides on oversharing remediation; how do we request an exception. Target: under 5 minutes.
2. **SC-002**: for these ten activities, find exactly one accountable role and the deciding forum:
   1. enterprise AI policy;
   2. risk tier definitions;
   3. High-tier approval;
   4. Low-tier approval;
   5. broad plugin publication;
   6. ownerless agent resolution;
   7. oversharing remediation;
   8. exception approval;
   9. spending policy creation (links to section 03);
   10. quarterly recertification.
3. **SC-003**: classify these ten requests. Expected tiers in brackets.
   1. A personal skill that formats meeting notes, no external data [Low].
   2. A departmental plugin with a read-only connector to a team SharePoint site [Medium].
   3. A Cowork scenario that sends email to external customers on a user's behalf [High].
   4. An agent with write access to the finance system [High].
   5. A request to build on Copilot Studio [out of scope].
   6. A partner agent from the agent store, read-only, for one team [Medium, the third-party minimum].
   7. An organization-wide declarative agent grounded on public HR policies, read-only [Medium].
   8. An agent that makes automated hiring decisions without human review [Prohibited].
   9. A Cowork plugin with an MCP connector updating a CRM for one department [High].
   10. A personal no-code agent summarizing the user's own mail [Low].
4. **SC-004**: trace a plugin from request to broad publication, and an ownerless agent from detection to resolution, naming the control and approver at each step.
5. **SC-001**: draft a governance structure (bodies, operating model choice, forum calendar) for a sample enterprise with five business units in under 60 minutes.

## 3. Cross-section checks

1. Section 06 uses only the new tier names and links to `../04-governance-operating-model/risk-tiers.md`; the glossary retires "certification tier".
2. Section 09 GOV-L and GOV-O definitions cover the governance measures the monitoring page uses; no new KPI ids.
3. Section 10 stage table has a "Governance evidence:" clause in the Exit criteria of every stage (SC-005).
4. Section 01 deferred entries for scope decision rules and risk appetite point to the policy framework page; the section 04 deferred entries for risk tiers and the AI council charter are resolved (SC-009).

## 4. Diagrams

1. Render the Mermaid diagrams. Open each `.drawio.svg` in draw.io without the local icon folder.
2. Check that numbered markers match the Steps list and that diagrams read in grayscale.
3. Confirm only official icons are used, legends list only the icons and gaps shown, and no Copilot Studio icon appears.

## 5. Sources

Spot-check five governance claims against Microsoft Learn and record the result in the pull request (SC-006).
