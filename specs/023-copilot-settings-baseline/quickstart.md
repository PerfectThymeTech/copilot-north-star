# Quickstart: Validate the Copilot settings baseline

## Prerequisites

PowerShell 7 and the repository root as the working directory.

## Automated checks

1. Before the page exists, run `pwsh -File tools/validate-docs.ps1` with the R1 to R7 block added: it fails with `Copilot settings register R1:` (D3: the checks fail without the content).
2. After implementation, run it again: 0 failures; R1 to R7 pass; the diagram index, source ids, icons, and links checks pass for the new page and diagrams.

## Review checks (named, manual)

| Check | How | Requirement |
|---|---|---|
| Completeness | Compare the register rows with the entries on [S-486] and the Copilot app experience controls on the verification date | FR-002, SC-001 |
| One opinion per stage | Each value row states one value per stage, no list of options | FR-004, SC-002 |
| One home per topic | Linked rows don't restate a value from the control baseline or a companion baseline | FR-006, FR-007, SC-003 |
| Fact accuracy | Spot-check paths, defaults, roles, and propagation times against the cited sources | FR-003, FR-011 |
| Foundation from one page | Pick three value rows and read the Foundation value, path, and role without opening another page | SC-005 |
| Approver split | The split is stated once, next to the control baseline rule; each value row's approver follows it; Fixed and Linked rows use "none" and the fixed deviation text | FR-005, FR-016, SC-002 |
| Coverage test | The rules subsection defines the coverage test once; the Pages and Notebooks, code previews, and Screen and camera sharing rows name it in *Verify*, and a failing test keeps the row Off | FR-008, FR-011 |
| Least privilege | Every Global Administrator role cell gives the reason no narrower documented role exists | FR-003 |
| Diagrams | Both follow the settings map; classes read in grayscale; icons from the icon register | FR-012 |
| Confidentiality | Group names are `<placeholders>`; no tenant identifiers | FR-015 |
