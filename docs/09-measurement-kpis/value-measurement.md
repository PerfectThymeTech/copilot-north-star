---
title: Value measurement
section: 09-measurement-kpis
status: foundation
audience: [business owner, program lead, finance partner, cost owner]
last-reviewed: 2026-11-24
diagram-style: reference
length-justification: Study design, signal strength, the survey default, estimate labels, and value-to-cost checks must stay together so one page yields a defensible value study.
---

# Value measurement

## Summary

High usage doesn't prove that Microsoft 365 Copilot or Copilot Cowork improved the work [S-460]. This page homes the North Star value study method for section 07 scenarios and section 08 workflows: measurement windows, staggered wave comparison, a sample rule that labels each result measured or directional, re-baselining, the Copilot impact survey default, and an optional, checked value-to-cost calculation. Microsoft-estimated signals, such as Copilot assisted hours, are always labeled estimates with status and never counted as value.

## Purpose and audience

Business owners design studies and supply data; the program lead owns VAL-L and VAL-O ([KPI catalog](./kpi-catalog.md)) and checks evidence; the finance partner supplies the cost rate; the cost owner relates value to unit cost. Copilot Studio is out of scope.

## Key considerations

### Value measurement: Microsoft's method

- Usage alone doesn't prove improvement; each metric needs a baseline in the system of record, a 90-day target, an owner, and a review date [S-460], [S-461].
- After go-live, measure with the same source and method; convert to money only with a finance-approved method; keep measured and modeled values separate [S-460].
- Before recommending, ask where the result came from, what else contributed, and what remains uncertain; report actual costs, financial value, payback period, and additional investment [S-460].
- Copilot Analytics can include the organization's own business metrics [S-458].

A comparison group or significance test is not documented by Microsoft (verified 2026-11-23); the North Star adds staggered waves.

### Value measurement: value study design

North Star default, adjustable: the measurement windows, comparison approach, sample rule, and re-baselining in this table.

| Element | North Star default | Microsoft guidance or fact |
|---|---|---|
| Metric and source | An existing business metric from the system of record or a time and quality study | Same source and method before and after [S-460] |
| Baseline window | 4 weeks before go-live: metric, unit, data source, sample, date | Baseline per metric [S-461] |
| Outcome window | Weeks 9 to 12 after go-live | 90-day target [S-461] |
| Comparison | Staggered wave comparison: later waves are the comparison group for earlier waves, with before and after in each group; the comparison wave goes live only after the outcome window. Plain before and after only where no later wave exists, labeled directional | None prescribed |
| Sample rule | "Measured (30 or more per group), directional (10 to 29, or a directional method), or not reported (under 10)"; groups under 10 are merged. The business impact report only when its own minimum of 65 Copilot and 65 non-Copilot users is met, labeled directional (decided 2026-11-23); the impact report is directional too | Business impact report: at least 65 and 65 users [S-416] |
| Result label | Measured needs 30 or more per group and a comparison group | Business impact differences not tested for significance [S-416] |
| Re-baselining | After a material change of process, system, or team, and at least every 12 months while reported; report against the newest baseline, keep the original for the long-term trend | Not documented by Microsoft (verified 2026-11-23) |
| Reporting checklist | The three questions, result label, signal class, events during the windows | Measured and modeled kept separate [S-460] |

Each value study keeps one record: scenario or workflow, metric, unit, data source, baseline window, outcome window, comparison approach, sample, version ("Original or re-measured, with trigger (material change or 12 months)"), value signals, and the optional value-to-cost calculation.

Illustrative example (placeholders, no real values):

| Study element | Section 07 customer briefing | Section 08 supplier onboarding |
|---|---|---|
| Baseline | `<preparation time per briefing>` minutes; time and quality study; `<30 or more briefings>`; 4 weeks before `<go-live date>` | `<days from request to vendor record>`; ERP system; `<all requests in the window>`; 4 weeks before `<go-live date>` |
| Comparison | `<wave 3 account teams>`, live after the outcome window | `<second procurement region>` |
| Windows | Baseline 4 weeks; outcome weeks 9 to 12 | Same |
| Result label | Measured at 30 or more per group, otherwise directional | Same |
| Value report | Change against baseline per group, signal class, events; assisted hours shown only as an estimate | Same |

### Value measurement: edge cases

- **Already live without a baseline** (North Star default, adjustable, part of the comparison approach): a retrospective baseline from the system of record for the 4 weeks before go-live where history exists, labeled directional, or a later wave as the comparison group.
- **Group too small**: the sample rule applies; merge groups under 10.
- **Seasonal or organizational change**: record events in the study record, compare with the comparison wave in the same calendar window, avoid baseline peaks, and re-baseline after a material change.

### Value measurement: Viva Insights reports

Insights Analysts run these advanced analysis templates on de-identified rows, and an Insights Administrator uploads business data [S-423]; Copilot licenses auto-assign the Viva Insights service plan [S-425]. Template handling: [Measurement data foundation](./measurement-data-foundation.md).

- **Copilot impact report** (generally available): 4 weeks after each employee's first Copilot use against the 4 weeks before, by cohort; no causal method [S-415].
- **Copilot business impact report** (generally available): usage against up to 5 outcome metrics uploaded monthly per person [S-422]; the measured population needs Viva Insights and Copilot licenses [S-416]; the sample rule above applies.
- **Copilot employee experience outcomes report** (generally available): Viva Glint outcomes against usage; needs Glint and Copilot licenses [S-419].

### Value measurement: value signals

Strongest first:

| Class | Example | Can show | Can't prove | Status |
|---|---|---|---|---|
| Business-system outcome | Cycle time, throughput, error rate | Outcome change for the measured group | Cause, without a comparison group | Organization's systems |
| Time and quality study | Timed task samples; quality review | Task time or quality change in the sample | Effect beyond the sample | Organization's method |
| Survey (self-reported) | Copilot impact statements [S-431] | Perceived change | Time or money gained | Generally available; Viva Pulse template [S-143] |
| Microsoft-estimated signal | Copilot assisted hours; Cowork Value tab; Agent 365 AI value (below) | Scale and trend of assisted activity | Any saving | Estimates, generally available or Frontier preview (below) |

Survey results are labeled self-reported and combined with business-system data, because self-reports can be inflated. Cowork uses the same design; credits per successful task come from the value study or the section 03 sampled review ([KPI catalog](./kpi-catalog.md)).

### Value measurement: survey default

North Star default, adjustable: Microsoft's four Copilot impact statements, verbatim, on a 5-point agreement scale [S-431]:

1. "When using Copilot I am more productive."
2. "Using Copilot allows me to complete tasks faster."
3. "Using Copilot helps me spend less mental effort on mundane or repetitive tasks."
4. "Using Copilot helps improve the quality of my work or output."

Viva Pulse runs them where licensed (Viva Suite, Viva Workplace Analytics and Employee Feedback, Viva Glint, or Microsoft Copilot) [S-432], and its results feed the Microsoft Copilot Dashboard [S-143]. Otherwise the organization's survey tool (the organization's choice) asks the same four statements, uploaded on a 0 to 100 scale [S-141]. A time-savings item is not documented by Microsoft (verified 2026-11-23). Participation is voluntary ([Measurement privacy](./measurement-privacy.md)).

### Value measurement: Microsoft-estimated signals

Each is context, labeled an estimate with status, never value:

- **Copilot assisted hours** in the Copilot Dashboard (estimate, generally available): 6 minutes per search, summary, or creation action, plus meeting duration for recaps; **Copilot assisted value** (estimate) applies a $72 per hour default that isn't saved between sessions; both were underestimated for email from 2025-06-01 to 2026-02-18 [S-141].
- **Cowork Value tab** (estimate, Frontier preview, verified 2026-11-23): Cowork assisted hours, which Microsoft calls a directional estimate [S-180].
- **Agent 365 Business Analytics AI value** (estimate, Frontier preview, verified 2026-11-23; 50 or more Copilot licenses): modeled hours times an hourly rate [S-446], [S-447].

### Value measurement: value reporting

- Report value per scenario, workflow, and wave against the newest baseline, with its result label and signal class, to VAL-O and the steering review ([Reviews and actions](./reviews-and-actions.md)).
- Relate value to [Optimization and unit economics](../03-licensing-and-cost/optimization-and-unit-economics.md) without restating it.
- Section 07 wave planning links here for the comparison-wave constraint ([Adoption strategy and waves](../07-adoption-change/adoption-strategy.md)).
- The Microsoft Scenario Library suggests success metrics by function and industry [S-462].

### Value measurement: value-to-cost calculation

North Star default, adjustable (optional; default reporting stays with operational outcomes and section 03 unit economics):

1. Count only time savings backed by business-system or study evidence; never Microsoft-estimated signals or self-reports alone.
2. Sum the hours per period, using group-level data only.
3. Multiply by the finance partner's fully loaded average cost per hour per role family, reviewed yearly; no individual pay data.
4. State capacity (time redeployed) or cash (spend reduced).
5. Compare with the section 03 cost for the same scope and period, with Microsoft's four figures [S-460].

Before the steering review, the finance partner confirms the rate and calculation, and the program lead confirms the sample and comparison rules.

## Recommendations

1. Record the baseline before go-live; don't start a wave without it.
2. Let the comparison wave go live only after the earlier wave's outcome window.
3. Label every value result measured or directional with its signal class, and show Microsoft-estimated signals only as labeled context.
4. Share value-to-cost results only after both checks.

## Diagrams

### D-09-07 – Value study timeline

**Tier**: generic

```mermaid
flowchart LR
  B["Baseline: weeks -4 to 0 in the system of record"] --> G["Earlier wave goes live"]
  G --> O["Outcome window: weeks 9 to 12"]
  O --> C["Comparison wave goes live"]
  C --> S{"People per group?"}
  S -->|"30 or more, with a comparison group"| M["Report labeled measured"]
  S -->|"10 to 29, or a directional method"| D["Report labeled directional"]
  S -->|"under 10"| N["Not reported; merge groups"]
```

**Legend**: Rectangles are study phases and results; the diamond is the sample rule; arrows show the order in time.

**Caption**: Supports the decision on when to take the baseline, when the comparison wave may go live, and which label a value result carries.

**Description**: The baseline is taken from the system of record in the 4 weeks before the earlier wave goes live. The outcome is measured in weeks 9 to 12 after go-live, while the later wave is still the comparison group; the comparison wave goes live only after that window. The report is labeled measured with 30 or more people per group and a comparison group, and directional with 10 to 29 people or a directional method; under 10 people it isn't reported, and groups are merged.

**Sources**: Facts only: [S-460], [S-461].

### D-09-08 – Value evidence flow

**Tier**: product-specific

![Diagram of the value evidence flow: in business systems, the system of record supplies the baseline and outcome, and a time and quality study adds task time and quality, to the value study record; the system of record also uploads outcomes to Viva Insights advanced analysis, whose business impact report adds a directional result. Viva Pulse survey results feed the value report and the Microsoft Copilot Dashboard. The finance partner adds the cost rate with section 03 unit economics, and the value report goes to the quarterly steering review, while Copilot assisted hours reach the review only on a dashed context line. A separate pair of adoption waves shows the comparison wave going live after the earlier wave.](./diagrams/value-measurement.drawio.svg)

**Steps**:

1. The baseline is taken from the system of record over the 4 weeks before go-live; the outcome later uses the same source and method.
2. The Copilot impact survey runs in Viva Pulse; results enter the value report as a self-reported signal.
3. The outcome is measured in weeks 9 to 12; a time and quality study supplies task time and quality where the system of record has no metric.
4. The comparison wave goes live after the earlier wave's outcome window.
5. Optionally, the business impact report runs on outcomes uploaded from the system of record (unnumbered connector); its result is labeled directional.
6. Copilot assisted hours are shown as context, labeled an estimate.
7. The value-to-cost calculation uses the finance partner's rate, beside the section 03 unit economics.
8. The checked result goes to the quarterly steering review.

**Legend**: Boundary boxes show scopes; the dashed inner box groups the adoption waves; numbered markers match the Steps list; solid unnumbered connectors are supporting flows; the dashed connector carries context only, never counted as value. Generic Microsoft 365 glyphs [S-002] show the system of record (Database), the time and quality study (Clock), the value study record (Clipboard Task List), the value report (Document Bullet List), the finance partner (People), section 03 unit economics (Data Trending), the waves (People Audience), and the steering review (People Team). Business systems have no official icon and use the Database glyph. Viva Pulse, the Microsoft Copilot Dashboard, and Viva Insights advanced analysis have no official icon and are labeled neutral shapes.

**Caption**: Shows which evidence counts toward a value result, which is directional, and which is context only before the steering review decides.

**Description**: In business systems, the system of record supplies the baseline and, with the same method, the outcome to the value study record; a time and quality study adds task time and quality in weeks 9 to 12. The system of record also uploads outcomes to Viva Insights advanced analysis, whose business impact report adds a directional result to the record. In the Microsoft 365 tenant, Viva Pulse runs the Copilot impact survey; its results feed the value report and the Microsoft Copilot Dashboard. In the program, the value study record passes its labeled result to the value report, and the finance partner adds the cost rate for the optional value-to-cost calculation, using section 03 unit economics. The value report goes to the quarterly steering review; Copilot assisted hours reach it only as context. In the adoption waves, the comparison wave goes live after the earlier wave's outcome window.

**Sources**: [S-002], [S-141], [S-143], [S-416], [S-422], [S-460].

## Security, governance, and measurement implications

- Value studies report group-level results; notice, voluntary participation, and retention follow [Measurement privacy](./measurement-privacy.md) and the section 07 default ([Measuring and sustaining adoption](../07-adoption-change/measuring-adoption.md)).
- The business impact upload holds per-person monthly outcome rows [S-422]; include it in the section 05 privacy assessment ([Compliance and privacy](../05-security-compliance-responsible-ai/compliance-and-privacy.md)).
- Statuses follow [Targets and thresholds](./targets-and-thresholds.md); gate criteria stay in [Roadmap and maturity](../10-roadmap-maturity/index.md).

## Known limitations and status

Verified 2026-11-23.

- Business impact report conflict: usage categories are "defined by the 25th and 27th percentiles" (likely the 75th), and 65 non-Copilot users are required beside a prerequisite that the measured population holds both licenses [S-416].
- The Cowork Value tab and Agent 365 Business Analytics are Frontier preview [S-180], [S-447].
- Government and sovereign cloud availability is not assessed.

## Deferred detail

- Deferred: Industry and function value metric catalogs (deepen in an organization-specific annex, outside the North Star)

## Related sections

- [Measurement and KPIs overview](./index.md)
- [KPI catalog](./kpi-catalog.md)
- [Targets and thresholds](./targets-and-thresholds.md)
- [Reviews and actions](./reviews-and-actions.md)
- [Measurement privacy](./measurement-privacy.md)
- [Personas and scenarios](../07-adoption-change/personas-and-scenarios.md)
- [Workflow design](../08-integration-workflows/workflow-design.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-141] Connect to the Microsoft Copilot Dashboard for Microsoft 365 customers: https://learn.microsoft.com/en-us/viva/insights/org-team-insights/copilot-dashboard
- [S-143] Measure Copilot impact in your organization (Viva Pulse): https://learn.microsoft.com/en-us/viva/pulse/viva-integrations/measure-copilot-impact-in-your-organization
- [S-180] Copilot Cowork usage (Microsoft 365 admin center): https://learn.microsoft.com/en-us/microsoft-365/admin/activity-reports/cowork-usage-report
- [S-415] Microsoft Copilot impact report (Viva Insights template): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/templates/microsoft-365-copilot-impact
- [S-416] Microsoft Copilot business impact report (Viva Insights template): https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/templates/copilot-business-impact
- [S-419] Copilot employee experience outcomes report: https://learn.microsoft.com/en-us/viva/insights/advanced/analyst/templates/copilot-employee-experience-outcome-report
- [S-422] Import business data via .csv upload (Viva Insights): https://learn.microsoft.com/en-us/viva/insights/advanced/admin/import-business-data-csv
- [S-423] Roles in Viva Insights: https://learn.microsoft.com/en-us/viva/insights/advanced/setup-maint/user-roles
- [S-425] Assign licenses (Viva Insights): https://learn.microsoft.com/en-us/viva/insights/advanced/setup-maint/assign-licenses
- [S-431] Microsoft Copilot Impact Survey template in Viva Glint: https://learn.microsoft.com/en-us/viva/glint/setup/copilot-impact-template
- [S-432] Viva Pulse licensing requirements: https://learn.microsoft.com/en-us/viva/pulse/get-started/licensing-requirements
- [S-446] Understand use case classification in Cowork and Agent 365: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/business-use-case-for-agents
- [S-447] Agent 365 Business Analytics: AI value: https://learn.microsoft.com/en-us/a365-business-analytics/reference/ai-value
- [S-458] Copilot controls: measurement and reporting: https://learn.microsoft.com/en-us/copilot/implement/copilot-controls-measurement-reporting
- [S-460] How to measure the business impact of AI, not just usage (Microsoft Adoption): https://adoption.microsoft.com/en-us/copilot/measure-business-impact/
- [S-461] Build your AI strategy in four decisions (Microsoft Adoption): https://adoption.microsoft.com/en-us/copilot/build-your-ai-strategy/
- [S-462] Microsoft Scenario Library (Microsoft Adoption): https://adoption.microsoft.com/en-us/scenario-library/
