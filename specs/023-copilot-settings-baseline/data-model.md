# Data Model: Copilot Settings Baseline

The "data" is the register on `docs/05-security-compliance-responsible-ai/copilot-settings-baseline.md`. Each entity maps to table columns that the validator reads ([contracts/validator-register-checks.md](./contracts/validator-register-checks.md)).

## Setting row

One entry that Microsoft Learn lists under Copilot > Settings or the Copilot app experience controls, or a Cloud Policy setting the register links to. A row is split across two tables keyed by **Setting**.

| Field | Table | Rule | Requirement |
|---|---|---|---|
| Setting | both | The name as the admin center or Cloud Policy shows it; unique; the same text in both tables and the revalidation checklist | FR-002, FR-014 |
| Category | values | User access, Data access, Copilot actions, Other settings, or Copilot app (the category Learn lists it under on the verification date) | FR-002, FR-012 |
| Path or policy | values | Admin center path or Cloud Policy name; for Linked elsewhere rows, a Markdown link to the home (and "Out of scope:" for out-of-scope rows) | FR-003, FR-006, FR-007 |
| Scope | values | "Tenant" or "Users and groups" (with `<placeholder>` group names); tenant-wide where Learn documents no group scope | FR-003, FR-015 |
| Microsoft default | values | As Learn states it, or "Not stated on Learn (2026-12-11)" (research R1) | FR-003 |
| Foundation, Controlled pilot, Production, Scale | values | Rows with a North Star value (On, Scoped to groups, Off until evaluated, Off (decided)): exactly one value each; "Same" repeats the previous stage; Fixed by Microsoft and Linked elsewhere rows hold "Fixed" or "Linked" in every stage | FR-004, SC-002, SC-003 |
| Class | values | One value class (below), describing the Foundation value | FR-012 |
| Role | values | Least-privileged role Learn names (AI Administrator unless Learn requires another). Global Administrator only where Learn requires it and no narrower documented role exists, with the reason in the cell (analyze Q4) | FR-003 |
| License | values | License the setting needs as the cited guidance documents it, or "Copilot Chat" / "Microsoft 365 Copilot"; where the cited guidance states none, say so with the verification date (for example "Not stated in the cited Microsoft guidance (2026-12-13)") | FR-003 |
| Status | values | GA, preview, or limited, with the verification date `YYYY-MM-DD` | FR-003, FR-014 |
| Sources | values | One or more `[S-nnn]` from the source register | FR-003 |
| Why | rationale | One line: why the value is right for an enterprise; Fixed by Microsoft and Linked elsewhere rows say why the row is fixed or where its value lives | FR-005 |
| Trade-off | rationale | One line: what the value gives up; Fixed by Microsoft and Linked elsewhere rows say "Not applicable" | FR-005 |
| Deviate when | rationale | One line: the condition for deviating, including the regulated business unit pattern where it applies; Fixed by Microsoft rows say "Not applicable: Microsoft enforces it" and Linked elsewhere rows say "Decided at the linked home" | FR-005, SC-002 |
| Approver | rationale | AI council, platform owner, or none (only for Fixed by Microsoft and Linked elsewhere rows) | FR-005, FR-016 |
| Verify | rationale | Where the applied value shows, and the propagation time, or "Learn doesn't state a propagation time"; rows gated by Purview coverage name the coverage test (below) | FR-011 |
| Roll back | rationale | How to return to the previous value, and any data effect | FR-011 |

## Value class

| Class | Meaning | Diagram marker |
|---|---|---|
| On | On for everyone in scope from Foundation | rectangle, tag "On" |
| Scoped to groups | On only for named `<placeholder>` groups | rounded rectangle, tag "Scoped" |
| Off until evaluated | Off at Foundation; a later stage names the value after a section 11 evaluation, or the row stays Off at every stage until its named review (for People Skills, the section 09 privacy review) approves a deviation. Copilot Frontier opens for the Frontier subset at Controlled pilot, the stage section 10 sets, without a prior evaluation, because section 11 evaluates preview features in that subset | hexagon, tag "Off until evaluated" |
| Off (decided) | A deliberate Off at every stage; changing it is a deviation under the approver split | flag (Mermaid asymmetric shape), tag "Off" |
| Fixed by Microsoft | Microsoft enforces or only informs; no decision | stadium, tag "Fixed" |
| Linked elsewhere | Another North Star page, companion issue, or service owns the value; includes out-of-scope entries with a link | parallelogram, tag "Linked" |

Rows with a North Star value are On, Scoped to groups, Off until evaluated, and Off (decided). Off (decided) came from analyze pass 1 (Q1).

## Approver

- **AI council**: settings that change a data flow, a provider, or a user-facing AI capability (FR-005).
- **Platform owner**: operational settings; for self-service purchases, after consulting the cost owner (FR-005).
- **None**: Fixed by Microsoft and Linked elsewhere rows (deviation happens at the home, if anywhere).

The split is stated once on the page, next to the control baseline rule it extends (FR-016).

## Coverage test

One coverage procedure, defined in the register's rules subsection, that the security and compliance reviewer runs before rollout: exercise the feature with test identities and synthetic data, check a sensitivity label where supported, and verify audit evidence and a DLP match with expected enforcement for the same test. For Pages and Notebooks, search new OneDrive items by user, time, and item; use `Loop` only for legacy SharePoint Embedded content. For each tested Page and Notebook, also record evidence that the intended retention policy is active and covers the item's actual storage location (OneDrive for new items; "All SharePoint Sites" for legacy `Loop` content); evidence for one location doesn't cover the other, and without it the rollout setting stays Disabled. It runs in Foundation for Pages, Notebooks, and code previews (higher-priority test group policies while the broad audience is Disabled), and inside the section 11 evaluation for Screen and camera sharing (dedicated test tenant; production remains Off). If evidence is missing or inconclusive, keep the rollout setting Off and record the gap under *Known limitations and status* (analyze Q2; research R4).

## Linked home

The North Star page, companion issue (#24, #27, #34, #35, #36), or Microsoft service that owns a Linked elsewhere row. Where the companion page doesn't exist yet, the Path or policy cell names the issue and says the value is deferred there (FR-007).

## Revalidation entry

One checkbox per Setting under *Copilot settings register items* in `docs/12-appendix/revalidation-checklist.md` (FR-014, SC-004).
