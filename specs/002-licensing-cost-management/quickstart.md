# Quickstart: Validate Licensing and Cost Management

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md)

## Prerequisites

- PowerShell 7 or later
- Local official icon sets in `docs/assets/icons/` (ignored by Git), including the Power Platform set
- draw.io VS Code extension for editing diagrams

## 1. Automated checks

```powershell
pwsh -File tools/validate-docs.ps1
```

Expected: 0 failures, 0 warnings. In particular:

- all eight pages in `docs/03-licensing-and-cost/` pass the section-page contract ([contracts/section-subpage.md](./contracts/section-subpage.md));
- each page has a generic and a product-specific diagram; product-specific diagrams have a Steps list ([contracts/reference-diagram.md](./contracts/reference-diagram.md));
- every `[S-nnn]` exists in the source register; every diagram id is in the diagram index once;
- `audience` values include only glossary roles (cost owner and finance partner are present in the glossary);
- `git ls-files docs/assets` prints nothing.

## 2. Reader tests

1. **SC-009**: from `docs/03-licensing-and-cost/index.md`, find the right page for: who gets a license; how much will Cowork cost us; why did a user lose Cowork access; how do we report cost by department; how do we reduce spend. Target: under 5 minutes.
2. **SC-001**: classify the ten test personas below with the persona matrix; at least nine must match the expected entitlement. The test set is deliberately different from the worked personas on the page.

   | # | Test persona | Frequency | Work-data grounding | Delegated multi-step work | Expected entitlement |
   |---|---|---|---|---|---|
   | 1 | Frontline retail associate looking up public product and policy information | Weekly | No | No | Copilot Chat |
   | 2 | Marketing writer drafting content from internal briefs and files | Daily | Yes | No | Microsoft 365 Copilot (Premium) |
   | 3 | Finance analyst who delegates the monthly reconciliation across workbooks and mail | Daily | Yes | Yes | Microsoft 365 Copilot (Premium) plus Cowork access |
   | 4 | Field service technician asking general web questions | Weekly | No | No | Copilot Chat |
   | 5 | Executive assistant summarizing mail, meetings, and calendars | Daily | Yes | No | Microsoft 365 Copilot (Premium) |
   | 6 | Procurement specialist who delegates multi-step vendor onboarding | Daily | Yes | Yes | Microsoft 365 Copilot (Premium) plus Cowork access |
   | 7 | Seasonal contractor with occasional general questions | Monthly | No | No | Copilot Chat |
   | 8 | Project manager producing status reports from Teams meetings and files | Daily | Yes | No | Microsoft 365 Copilot (Premium) |
   | 9 | HR operations lead who delegates case processing across documents with approval | Daily | Yes | Yes | Microsoft 365 Copilot (Premium) plus Cowork access |
   | 10 | Warehouse supervisor asking general questions a few times a month | Monthly | No | No | Copilot Chat |
3. **SC-002**: fill the forecast worksheet for one department with four scenarios and derive per-user and policy limits in under 60 minutes.
4. **SC-003**: answer three overlapping-policy cases (who has access, which limits apply) using the spending policy patterns page.

## 3. Cross-section checks

1. Section 10 stage table has a "Cost evidence:" clause in the Exit criteria of every stage; section 03 links to it without restating it (SC-005).
2. Section 09 COS-L and COS-O definitions cover the cost measures referenced by the optimization levers; no new KPI ids were added (SC-004).
3. Section 04 has one line under the responsibility table naming cost owner and finance partner; the full cost responsibility allocation is on the spending policy patterns page.
4. The three deferred entries on price points, forecasting (section 03), and unit economics (section 09) are resolved or re-pointed (SC-008).

## 4. Diagrams

1. Render the Mermaid diagrams; open each `.drawio.svg` in draw.io without the local icon folder.
2. Check that numbered markers match the Steps list and that diagrams read in grayscale.
3. Confirm every icon comes from an official set recorded in the source register, and that no Copilot Studio icon is used.

## 5. Sources

Spot-check five licensing or billing claims against Microsoft Learn and record the result in the pull request (SC-006).
