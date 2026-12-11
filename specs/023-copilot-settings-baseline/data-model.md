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
| Foundation, Controlled pilot, Production, Scale | values | Exactly one value each; "Same" repeats the previous stage; Fixed by Microsoft and Linked elsewhere rows hold "Fixed" or "Linked" in every stage | FR-004, SC-002, SC-003 |
| Class | values | One value class (below), describing the Foundation value | FR-012 |
| Role | values | Least-privileged role Learn names (AI Administrator unless Learn requires another) | FR-003 |
| License | values | License the setting needs, or "Copilot Chat" / "Microsoft 365 Copilot" | FR-003 |
| Status | values | GA, preview, or limited, with the verification date `YYYY-MM-DD` | FR-003, FR-014 |
| Sources | values | One or more `[S-nnn]` from the source register | FR-003 |
| Why | rationale | One line: why the value is right for an enterprise | FR-005 |
| Trade-off | rationale | One line: what the value gives up | FR-005 |
| Deviate when | rationale | One line: the condition for deviating, including the regulated business unit pattern where it applies | FR-005 |
| Approver | rationale | AI council, platform owner, or none (only for Fixed by Microsoft and Linked elsewhere rows) | FR-005, FR-016 |
| Verify | rationale | Where the applied value shows, and the propagation time, or "Learn doesn't state a propagation time" | FR-011 |
| Roll back | rationale | How to return to the previous value, and any data effect | FR-011 |

## Value class

| Class | Meaning | Diagram marker |
|---|---|---|
| On | On for everyone in scope from Foundation | rectangle, tag "On" |
| Scoped to groups | On only for named `<placeholder>` groups | rounded rectangle, tag "Scoped" |
| Off until evaluated | Off at Foundation; a later stage names the value after a section 11 evaluation or a named review | hexagon, tag "Off until evaluated" |
| Fixed by Microsoft | Microsoft enforces or only informs; no decision | stadium, tag "Fixed" |
| Linked elsewhere | Another North Star page, companion issue, or service owns the value; includes out-of-scope entries with a link | parallelogram, tag "Linked" |

A sixth class for a deliberate, permanent Off is an open analyze item (research R4).

## Approver

- **AI council**: settings that change a data flow, a provider, or a user-facing AI capability (FR-005).
- **Platform owner**: operational settings; for self-service purchases, after consulting the cost owner (FR-005).
- **None**: Fixed by Microsoft and Linked elsewhere rows (deviation happens at the home, if anywhere).

The split is stated once on the page, next to the control baseline rule it extends (FR-016).

## Linked home

The North Star page, companion issue (#24, #27, #34, #35, #36), or Microsoft service that owns a Linked elsewhere row. Where the companion page doesn't exist yet, the Path or policy cell names the issue and says the value is deferred there (FR-007).

## Revalidation entry

One checkbox per Setting under *Copilot settings register items* in `docs/12-appendix/revalidation-checklist.md` (FR-014, SC-004).
