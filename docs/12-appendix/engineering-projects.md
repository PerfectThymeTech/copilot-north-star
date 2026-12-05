---
title: Engineering projects
section: 12-appendix
status: foundation
audience: [enterprise architect, platform owner, program lead, cost owner, security and compliance reviewer, business-unit governance lead]
last-reviewed: 2026-12-05
diagram-style: reference
length-justification: The portfolio keeps every project's gaps, roadmap fields, work steps, and Copilot and Cowork answer on one page, so the program lead can turn assessment gaps into roadmap items from one reading.
owner: enterprise architect
---

# Engineering projects

## Summary

This page lists the engineering projects an organization builds to run Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork at scale. Each project closes documented gaps from sections 01 to 11, carries every field a section 10 roadmap item needs, and says in labeled work steps how Copilot or Cowork applies: as the main help, with people reviewing (Copilot or Cowork); together with other tools (Combined); or not at all (Automation only). The portfolio is a North Star default, adjustable: an organization takes on the projects whose gaps its [maturity assessment](../10-roadmap-maturity/maturity-assessment.md) finds, and gates still advance on evidence, not on finished projects. Each project is built once and extended per business unit. Further tables acknowledge automation an enterprise already runs, extend the automation catalog, list content Copilot or Cowork can draft, and name the Microsoft product gaps that limit projects. The appendix placement is interim ([DR-143](./decision-log.md)).

## Purpose and audience

The enterprise architect owns this page and reviews it at each quarterly compliance review. The program lead turns the projects that match the organization's assessment gaps into [roadmap items](../10-roadmap-maturity/roadmap-planning.md) and sets their horizon and status; each workstream owner plans and funds its projects; the cost owner and the security and compliance reviewer use each entry's cost consideration and Security and compliance field. Scope: Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork for work or school accounts. Copilot Studio is out of scope ([DR-139](./decision-log.md)), and non-commercial clouds and the organization-specific annex are excluded.

## Key considerations

The subsections below explain how the portfolio is built and how Copilot or Cowork applies, then list the capabilities used, the projects by stage, and the tables that complete the portfolio.

### Engineering projects: capabilities used

## Recommendations

1. Start from the maturity assessment: take on only the projects whose gaps it finds, and copy each into a section 10 roadmap item.
2. Build each project once for the organization, and extend it per business unit and, where residency requires, per region.
3. Keep every manual procedure as the fallback behind the automation that replaces it.
4. Review every Copilot or Cowork output before it is sent, published, or used in a decision.
5. Keep pre-authorized routine sends within their bounds, and renew or remove them at each quarterly review.
6. Judge the acknowledged items' relevance at the next quarterly review.
7. Re-check preview, planned, and product gap claims each quarter through the revalidation checklist.

## Diagrams

The diagrams show the portfolio by stage and workstream, the dependencies between projects, and the Microsoft products each project combines with Copilot and Cowork.

## Security, governance, and measurement implications

Every project follows the shared rules in this section; each entry's Security and compliance field adds only what is specific to it.

## Known limitations and status

- The gap inventory behind this page is a snapshot dated 2026-12-05; it is kept with the feature specification and isn't maintained.
- The appendix placement is interim; moving the page into a section is a new decision ([DR-143](./decision-log.md)).

## Deferred detail

- Deferred: organization-specific sizing, funding, and horizons of each project (deepen in the organization-specific annex)

## Related sections

- [Roadmap planning](../10-roadmap-maturity/roadmap-planning.md)
- [Maturity assessment](../10-roadmap-maturity/maturity-assessment.md)
- [Stage criteria](../10-roadmap-maturity/stage-criteria.md)
- [Automation catalog](../11-continuous-evaluation/automation-catalog.md)
- [Change intake](../11-continuous-evaluation/change-intake.md)

## References

- [S-001] Researcher's draft: Microsoft 365 Copilot + Cowork North Star Architecture: Local file, not committed (docs/reference/)
