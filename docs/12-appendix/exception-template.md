# Exception template

Use this template to record a time-bound, approved deviation from a policy, control, or standard. Every exception has an owner, a rationale, and an expiry; an exception without an expiry is not allowed. Real exceptions are not stored in this documentation (no customer, tenant, or non-public data); keep them in your organization's governance system and use this template for the fields.

```markdown
## EX-<nnn> – <Short title>

- **Scope**: <what policy, control, or standard is excepted, and for whom>
- **Owner**: <role, not a named individual>
- **Rationale**: <why the exception is needed>
- **Approver**: <role>
- **Granted**: YYYY-MM-DD
- **Expires**: YYYY-MM-DD
- **Review date**: YYYY-MM-DD
- **Status**: active | expired | closed
```

## Guidance

- Approvers are roles from the [glossary](./glossary.md), typically the AI council or the security and compliance reviewer.
- Review the exception at or before the review date; close it or let it expire at the expiry date.
- Link the exception to the policy or control in the [governance section](../04-governance-operating-model/index.md).
