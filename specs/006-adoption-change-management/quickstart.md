# Quickstart: Validate Adoption and Change Management

**Plan**: [plan.md](./plan.md) | **Contracts**: [adoption-page.md](./contracts/adoption-page.md), [adoption-artifacts.md](./contracts/adoption-artifacts.md) | **Data model**: [data-model.md](./data-model.md)

## Prerequisites

- PowerShell 7+ at the repository root on branch `006-adoption-change-management`.
- Official icon sets extracted to the ignored `docs/assets/icons/` (only needed to regenerate diagrams).

## 1. Automated validation

```powershell
pwsh -File tools/validate-docs.ps1
```

**Expected**: `PASSED` with 0 failures.
- No uncited or unknown source ids.
- Every diagram id D-07-01 to D-07-18 is in the diagram index.
- Every page has a "Deferred:" entry.
- Any page over 900 words carries a `length-justification` (WARN without it).

## 2. Structural checks

| Check | Expected |
|---|---|
| Section 07 contains `index.md` plus the eight pages listed in [plan.md](./plan.md) | 9 pages, each with the front matter of [adoption-page.md](./contracts/adoption-page.md) |
| Each page has a Mermaid diagram and a `.drawio.svg` with a `**Steps**:` list | 18 diagrams; `adoption-enablers.drawio.svg` deleted; no broken image links |
| North Star defaults from the clarifications | Each labeled "North Star default, adjustable" on exactly one home page |
| Cross-section defaults | Section 05 settings table has the in-product feedback row; the section 11 Pilot row names the Frontier subset and links to section 07 |
| Light track start | `adoption-strategy.md` states the identity condition: Conditional Access covers all employees who can reach Copilot Chat, otherwise the light track opens at Production |
| 30-day notice | Custom organizational message to "Inactive Copilot users" with its requirements and the 28-day window labeled; section 03 holds the group-level license rule |
| Progress reporting and roles | `change-management.md` has the progress-reporting table (monthly, quarterly, wave-close) linked to section 04 forums and section 09 KPIs; `communication-templates.md` names the Organizational Messages Writer and Approver holders |
| Organization-wide launch condition | Pilot plus at least one standard wave closed and the stable-kit test stated; section 10 Production evidence reads "pilot and one further wave closed", and the 300-user example meets it with the pilot and the organization-wide launch |
| Microsoft defaults that differ (feedback content samples and Microsoft follow-up, report name concealment) | Microsoft's default stated next to the North Star default with the rationale |
| Copilot Studio | Mentioned only as a scope statement |
| Templates | Placeholders in angle brackets only; no personal data or tenant identifiers |
| Works council and privacy content | Labeled "Examples only; not legal advice" |

## 3. Reader tests

Run each test with a reader who has not seen the drafts. Record pass or fail in the PR description.

| Test | Scenario | Pass when |
|---|---|---|
| SC-001 | Plan waves for an organization with five business units (Copilot Chat for 20,000 users; Premium for 4,000; Cowork for 400) | In under 30 minutes, the plan names wave order, size, outcomes and baselines, sponsors, readiness checks (with links to 03, 05, 10), the calendar, and when the organization-wide launch happens, using only [adoption-strategy.md](../../docs/07-adoption-change/adoption-strategy.md) |
| SC-002 | Five personas: facilities technician (Copilot Chat), legal counsel (Premium), sales account manager (Premium), bid manager (Premium plus Cowork), business maker | Within 2 minutes per persona, the reader finds the entitlement (from section 03), at least two scenarios, and the training path; all 15 lookups match the intended answer |
| SC-003 | Design the champion network for a 2,000-person business unit with 25 teams on 4 sites | In under 20 minutes: champion count, selection, time, cadence, recognition, the Frontier subset, and community channels |
| SC-004 | One wave | In under 30 minutes: communication calendar plus a launch message, a 30-day notice with re-enablement offer, a 60-day reclamation notice, and a new-feature announcement from [communication-templates.md](../../docs/07-adoption-change/communication-templates.md) |
| SC-005 | Five issues: how-to question, missing license, wrong answer, suspected data exposure, feature request | Tier, owner, response target, and destination named for all five |
| SC-006 | A wave three months after launch with one low-usage team of 8 people | At least four signals with sources, the group-size rule (the team is below 10, so it is combined or reported via an alternative signal), the re-enablement offer at 30 days, the 60-day reclamation path, and the fallback when report names stay concealed |
| SC-007 | Source check | Every product and licensing claim in section 07 cites a register source with a verification date; every preview or changing claim is labeled |
| SC-008 | Conventions check | Automated validation passes and the structural checks above hold for all 9 pages |
| SC-009 | Five questions: "how do we plan rollout waves?", "what training does a Cowork user need?", "how many champions do we need?", "how do we tell users their license is being reviewed?", "how do we measure adoption?" | Right page found from the section overview within 5 minutes |
| SC-010 | Deferred entries | Entries in sections 03, 06, 07, 10, and 11 that pointed to section 07 are resolved or re-pointed; no deferred entry points to section 07 without a matching page |
| SC-011 | Roadmap | Section 10 shows an "Adoption evidence:" clause (3–12 words) per stage, and section 07 explains how to produce each item; section 09 ADO and VAL definitions mention the wave program and light track |

## 4. Diagram review

- Open each `.drawio.svg` in GitHub preview: white canvas, titled boundary boxes, official icons with product names, numbered steps matching the Steps list.
- Neutral shapes are used only for the icon gaps listed in research R11, and each is listed in the Legend.
- Grayscale legibility: step numbers and labels remain readable.
