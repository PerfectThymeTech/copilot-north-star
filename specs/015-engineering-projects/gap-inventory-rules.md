# Gap inventory rules

**Feature**: [015-engineering-projects](./spec.md) | **Inventory**: `gap-inventory.csv` (snapshot 2026-12-05)

Rows that take their disposition from a rule name it in the `rule` column; every other row has a written `reason`. The row counts are computed from the CSV.

| Rule | Statement | Rows |
|---|---|---|
| GR-1 | A Deferred detail entry that names the organization-specific annex is excluded (FR-020). | 61 |
| GR-2 | A known limitation that only informs, such as a status label, a naming or page conflict, a stated Microsoft limit, or a North Star design note, implies no work and is excluded. | 158 |
| GR-3 | An item about government or sovereign clouds, or that states the commercial cloud is assumed, is excluded (scope). | 54 |
| GR-4 | An exit criterion clause judged "engineering: no" is excluded, with the judgment in the engineering column. | 78 |
| GR-5 | Something Microsoft doesn't document or provide that blocks or limits no project is a Microsoft product gap with the target "inventory only". | 92 |
| GR-6 | A section 02 statement that summarizes a gap from sections 03 to 11 takes the disposition of the detailed item. | 25 |
| GR-7 | A manual procedure, organization's choice, or not-documented sentence that states a North Star rule, a licensing fact, or guidance rather than a gap is excluded. | 36 |
