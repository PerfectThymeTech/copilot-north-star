# Contract: Validator register checks (R1 to R7)

A block in `tools/validate-docs.ps1` headed `# ---------- Copilot settings register (specs/023-copilot-settings-baseline) ----------`. Each failure starts with `Copilot settings register R<n>:` and names the setting. The checks are written before the page exists and fail without it (constitution D3).

| Check | Rule | Requirement |
|---|---|---|
| R1 | The page exists and has the two tables under `Copilot settings register: values` and `Copilot settings register: rationale`, with the exact columns in [register-page.md](./register-page.md) and at least one row each. The register link (a Markdown link to the page, optionally with an anchor) is present at each required location: the *Copilot settings and release preferences* row under `Logical architecture: Control plane` in `docs/02-target-architecture/logical-architecture.md`, the *Foundation* row under `Capabilities and controls: Microsoft controls by stage` in `docs/10-roadmap-maturity/capabilities-and-controls.md`, and the `Control baseline default settings` subsection of `docs/05-security-compliance-responsible-ai/control-baseline.md`. Links elsewhere on those pages don't count, and a failure names the page and location | FR-001, FR-003, FR-013 |
| R2 | No empty cell in either table | FR-003, FR-005, FR-011 |
| R3 | Class is one of the value classes in the data model | FR-012 |
| R4 | Value rows (On, Scoped to groups, Off until evaluated, Off (decided)) have four stage cells that aren't "Fixed", "Linked", or "—", and Foundation isn't "Same" (data model: "Same" repeats the previous stage); Fixed by Microsoft rows hold "Fixed" and Linked elsewhere rows hold "Linked" in every stage cell, and Linked elsewhere rows have a Markdown link or an issue reference (`#NN`) in Path or policy | FR-004, FR-006, FR-007, SC-002, SC-003 |
| R5 | Sources has at least one `[S-nnn]`; Status has a `YYYY-MM-DD` date | FR-003, FR-014, SC-004 |
| R6 | Both tables list the same settings, each once; Approver is AI council, platform owner, or none; none appears on every Fixed by Microsoft and Linked elsewhere row and only there; those rows' *Deviate when* is "Not applicable: Microsoft enforces it" (Fixed by Microsoft) or "Decided at the linked home" (Linked elsewhere) | FR-005, SC-002 |
| R7 | Every setting appears as exactly one checkbox under `## Copilot settings register items` in the revalidation checklist, written `- [ ] <Setting>: <what to re-check>` (the exact Setting text, then a colon) | FR-014, SC-004 |
