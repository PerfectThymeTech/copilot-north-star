---
title: Copilot settings baseline
section: 05-security-compliance-responsible-ai
status: foundation
audience: [platform owner, security and compliance reviewer, AI council, cost owner]
last-reviewed: 2026-12-11
diagram-style: reference
length-justification: The register's two tables must stay on one page so a tenant can be configured and checked from it.
---

# Copilot settings baseline

## Summary

This register covers every entry under Copilot > Settings in the Microsoft 365 admin center, plus the Microsoft Copilot app controls that are managed elsewhere [S-486]. For each setting, the values table gives:

- the path or policy and the scope
- the Microsoft default and one North Star value per maturity stage
- the least-privileged role, the license, the status, and the sources

The rationale table then gives, one line each: why the value fits an enterprise, the trade-off, when to deviate, who approves, how to verify, and how to roll back. New data flows stay off until evaluated. A value that another page owns is linked, not restated.

## Purpose and audience

The AI Administrator and the platform owner configure a new tenant from this page. The security and compliance reviewer compares a tenant with it at each [gate review](../10-roadmap-maturity/gate-reviews.md). The AI council and the cost owner use it to see which defaults they may change. Group names are `<placeholders>`, and the page holds no tenant identifiers.

## Key considerations

### Copilot settings register: rules

- **Stages**: Foundation, Controlled pilot, Production, and Scale follow the [stage criteria](../10-roadmap-maturity/stage-criteria.md). Agentic enterprise inherits Scale. "Same" repeats the previous stage.
- **Off until evaluated**: the setting turns on from Controlled pilot once a [section 11 evaluation](../11-continuous-evaluation/adoption-decisions.md) passes, unless section 10 names a later stage. If a row's named review isn't a section 11 evaluation, the setting stays Off at every stage until that review approves a deviation.
- **Value classes** (the Class column describes the Foundation value):
  - On: on for everyone in scope from Foundation.
  - Scoped to groups: on only for named `<placeholder>` groups.
  - Off until evaluated: off at Foundation, as described above.
  - Off (decided): a deliberate Off at every stage. Changing it is a deviation.
  - Fixed by Microsoft: Microsoft enforces the behavior or only informs; there's nothing to decide.
  - Linked elsewhere: another North Star page, a companion baseline, or another service owns the value. Out-of-scope entries are listed this way, with a link.
- **Fixed and linked rows**: Trade-off is "Not applicable" and the approver is "none". *Deviate when* is "Not applicable: Microsoft enforces it" for Fixed by Microsoft rows and "Decided at the linked home" for Linked elsewhere rows. A companion baseline that has no page yet is named by its issue, and its value is deferred there.
- **Microsoft default**: as current Microsoft Learn states it, or "Not stated on Learn (2026-12-11)". In that case the row's Verify step records the tenant's observed state at Foundation. Superseded pages aren't cited.
- **Role and status**: the role is the least-privileged one Learn names. Global Administrator appears only where Learn requires it and documents no narrower role, with the reason in the cell. Status is GA unless Learn marks the entry as preview, or as limited ("where available").
- **Coverage test**: before a row gated by Microsoft Purview coverage turns on, the security and compliance reviewer runs three checks in the tenant:
  - a sensitivity-labeled test item
  - an audit search for the app (`Loop` for Pages and Notebooks [S-577])
  - a DLP test match

  The test runs in Foundation for Pages, Notebooks, and code previews. For Screen and camera sharing, it runs inside the section 11 evaluation. If it fails, the row stays Off and the gap goes to *Known limitations and status*.

### Copilot settings register: values

| Setting | Category | Path or policy | Scope | Microsoft default | Foundation | Controlled pilot | Production | Scale | Class | Role | License | Status | Sources |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|

### Copilot settings register: rationale

| Setting | Why | Trade-off | Deviate when | Approver | Verify | Roll back |
|---|---|---|---|---|---|---|

## Recommendations

## Diagrams

## Security, governance, and measurement implications

## Known limitations and status

## Deferred detail

## Related sections

## References
