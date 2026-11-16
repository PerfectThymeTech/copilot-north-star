# Exception template

Use this template to record a time-bound, approved deviation from a policy, control, or standard. Every exception has an owner, a rationale, and an expiry; an exception without an expiry is not allowed. Real exceptions are not stored in this documentation (no customer, tenant, or non-public data); keep them in your organization's governance system and use this template for the fields.

```markdown
## EX-<nnn> – <Short title>

- **Scope**: <what policy, control, or standard is excepted, and for whom>
- **Owner**: <role, not a named individual>
- **Rationale**: <why the exception is needed>
- **Compensating controls**: <controls that reduce the risk while the exception is active>
- **Approver**: <role>
- **Granted**: YYYY-MM-DD
- **Expires**: YYYY-MM-DD (at most 90 days after Granted; North Star default, adjustable)
- **Review date**: YYYY-MM-DD
- **Status**: active | lapsed | closed
```

## Guidance

- Approvers are roles from the [glossary](./glossary.md): the AI council approves exceptions after the security and compliance reviewer assesses the risk (see [approvals and exceptions](../04-governance-operating-model/approvals-and-exceptions.md)).
- Review the exception at or before the review date; renew it with a new approval, or close it.
- An exception that reaches its expiry without renewal lapses and the control applies again.
- Every exception lists compensating controls; an exception without them is not approved.
- Link the exception to the policy or control in the [governance section](../04-governance-operating-model/index.md).
