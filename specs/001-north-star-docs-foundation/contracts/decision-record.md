# Contract: Decision Record

Applies to `docs/12-appendix/decision-log.md` (constitution: Architecture Deliverable Standards;
FR-016, FR-020, SC-008).

## Format

One level-2 heading per record, newest last:

```markdown
## DR-001 – <Title>

- **Status**: proposed | accepted | superseded (by DR-nnn)
- **Date**: YYYY-MM-DD
- **Context**: <why a decision was needed>
- **Options considered**: <list>
- **Decision**: <chosen option>
- **Consequences**: <trade-offs and follow-ups>
- **Affects**: <section ids and diagram ids>
- **Sources**: <[S-nnn] ids>
```

## Discrepancy records

Differences between the researcher's draft and official documentation, and removals of Copilot Studio
content, are recorded as decision records with the draft statement, the verified statement, and the
resolution. Official sources win (FR-020).

## Validation (automated)

- Ids unique and sequential; required fields present; status from the allowed set.
- `Affects` references existing section and diagram ids; `Sources` ids exist in the register.
