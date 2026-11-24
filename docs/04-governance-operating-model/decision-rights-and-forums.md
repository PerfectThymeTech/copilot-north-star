---
title: Decision rights and forums
section: 04-governance-operating-model
status: foundation
audience: [AI council, platform owner, security and compliance reviewer, business-unit governance lead, business owner, program lead]
last-reviewed: 2026-11-16
diagram-style: reference
length-justification: The ten-role responsibility allocation with seventeen activities and the five-forum calendar are needed in full on one page so every activity has exactly one accountable role.
---

# Decision rights and forums

## Summary

Every governance activity has exactly one accountable role. The AI council is accountable for enterprise AI policy, risk tiers, High-tier approvals, and exceptions; the platform owner for platform policy, Medium-tier approvals, publication, and lifecycle; the business-unit governance lead for Low-tier approvals; the security and compliance reviewer for data access and oversharing. Five forums decide on a fixed calendar; administrators apply their decisions in Microsoft 365. Makers never approve their own work.

## Purpose and audience

Forum chairs and role holders use this page to check who decides and when. Bodies: [Governance operating model](./operating-model.md).

## Key considerations

### Decision rights: responsibility allocation

**R** = does the work, **A** = accountable, **C** = consulted, **I** = informed. High-tier approval: the security and compliance review (**R**) passes before the AI council decides (**A**).

| Activity | AI council | platform owner | security and compliance reviewer | business-unit governance lead | business owner | maker/developer | operations and support | adoption champion | program lead | enterprise architect |
|---|---|---|---|---|---|---|---|---|---|---|
| Enterprise AI policy and risk appetite | A/R | C | C | C | C | I | I | I | R | C |
| Risk-tier definitions | A | C | R | C | I | I | I | I | C | C |
| Platform policy and architecture | C | A/R | C | I | I | I | C | I | I | R |
| Use-case value and funding | I | C | C | C | A/R | C | I | C | C | I |
| Low-tier approval | I | I | I | A/R | C | C | I | I | I | I |
| Medium-tier approval | I | A | R | C | C | C | C | I | I | C |
| High-tier approval | A | C | R | C | C | C | C | I | I | C |
| Data, tool, and permission approval | I | C | A/R | I | C | C | I | I | I | C |
| Build and maintain | I | C | C | I | A | R | C | I | I | C |
| Broad plugin or agent publication | I | A/R | R | C | C | C | C | I | I | C |
| Ownerless agent resolution | I | A/R | I | R | R | I | C | I | I | I |
| Oversharing remediation | I | R | A | C | R | I | C | I | I | I |
| Exception approval | A | C | R | C | R | I | I | I | I | C |
| Quarterly recertification | I | A | C | R | R | R | C | I | I | I |
| Monitoring and retirement | I | A | C | I | R | R | R | I | I | I |
| AI incident response | I | R | A | I | C | C | R | I | I | C |
| Roadmap upkeep, adoption, and measurement | I | C | I | R | C | I | C | R | A/R | C |
| Roadmap and target stage approval, and stage gate decisions ([Gate reviews](../10-roadmap-maturity/gate-reviews.md)) | A | C | C | R | C | I | C | I | R | C |

The platform owner temporarily owns ownerless agents until they are resolved within 30 days (North Star default, adjustable). Cost activities (cost owner, finance partner) follow the cost responsibility allocation on [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md).

### Forum calendar

| Forum | Members | Cadence | Inputs | Decisions | Records |
|---|---|---|---|---|---|
| AI council | AI council; program lead; security and compliance reviewer | Monthly plus ad hoc | High-tier requests, exceptions, escalations | Policy, risk tiers, High tier, exceptions, roadmap, stage gates | Decision log |
| Design authority and publishing board | platform owner; enterprise architect; security and compliance reviewer | Every 2 weeks | Medium-tier requests, release evidence | Medium tier, publication, configuration | Agent registry |
| Business-unit governance review | business-unit governance lead; business owner | Monthly | Intake, ownerless agents | Low tier, escalations | Intake log |
| Operations review | operations and support; platform owner | Weekly in pilots and wave support periods, monthly otherwise ([review cadence](../09-measurement-kpis/reviews-and-actions.md)) | Incidents, alerts | Remediation, blocks | Incident records |
| Quarterly governance review | platform owner; program lead; business-unit governance leads | Quarterly | Recertifications due, access reviews | Recertify, retire, policy updates | Review minutes |

Cadences and target decision times (5, 10, and 20 business days for Low, Medium, and High) are North Star defaults, adjustable.

### Decision rights: separation of duties principle

No one approves work they built or requested; when the normal approver has a conflict, the Copilot center of excellence or another business unit's governance lead decides instead, as set out in [Approvals and exceptions](./approvals-and-exceptions.md).

### Decision rights: who applies decisions

AI Administrator manages all aspects of Microsoft Copilot and is privileged [S-095]. AI Administrators and Global Administrators manage agents in the Agent 365 registry; AI Reader can only view it [S-089]. Global Administrators create spending policies; AI Administrators can only edit them [S-064].

## Recommendations

1. Publish this allocation with exactly one accountable role per activity.
2. Schedule the five forums for the year, each with a chair and alternate.
3. Record each decision with tier, approver, and date.
4. Reserve AI Administrator for the platform team; give forum members AI Reader.
5. Review decision times quarterly.

## Diagrams

### D-04-05 – Decision flow across forums

**Tier**: generic

```mermaid
flowchart LR
    R["Request"] --> B["Business-unit review"]
    B -->|"Low tier: decide"| L["Decision recorded"]
    B -->|"Medium or High tier"| P["Design and publishing board"]
    P -->|"Medium tier: decide"| L
    P -->|"High tier or exception"| C["AI council"]
    C -->|"decide"| L
    L --> O["Operations review"]
    O -->|"incidents and findings"| Q["Quarterly review"]
    Q -->|"policy updates"| C
```

**Legend**: Rectangles are forums or records; labeled arrows show the routing condition or output.

**Caption**: Supports routing each request to the forum that decides it and feeding findings back into policy.

**Description**: A request enters business-unit review, which decides Low-tier requests and sends Medium- and High-tier requests to the design authority and publishing board. The board decides Medium-tier requests and sends High-tier requests and exceptions to the AI council. Every decision is recorded and then monitored by the operations review, whose incidents and findings go to the quarterly review, which proposes policy updates to the AI council.

**Sources**: North Star design; no product facts.

### D-04-06 – Forum decisions applied in Microsoft 365

**Tier**: product-specific

![Diagram of decision rights: business-unit review escalates to the design authority and publishing board, which escalates to the AI council; a Global Administrator in Microsoft Entra ID applies council decisions in cost management, an AI Administrator applies board decisions in the Agent 365 registry and Copilot settings, and the operations review reads the registry through the AI Reader role.](./diagrams/decision-rights-and-forums.drawio.svg)

**Steps**:

1. Business-unit review escalates Medium- and High-tier requests to the design authority and publishing board.
2. The board escalates High-tier requests and exceptions to the AI council.
3. Council decisions that need tenant-wide privileges, such as spending overrides, go to a Global Administrator.
4. The Global Administrator creates or changes spending policies in cost management [S-064].
5. Board decisions go to an AI Administrator [S-095].
6. The AI Administrator publishes, assigns, blocks, or reassigns agents in the Agent 365 registry, which records owners and availability [S-082], [S-089].
7. The AI Administrator applies Copilot settings, such as disabling models [S-006].
8. The operations review uses the AI Reader role.
9. AI Reader gives read-only access to the registry for monitoring [S-089].

**Legend**: Boundary boxes show forums, Microsoft Entra ID roles, and the Microsoft 365 admin center; numbered markers match the Steps list; official Azure Entra identity roles icon [S-005] and Microsoft Agent 365 (Power Platform set) icon [S-073]; Microsoft 365 generic glyphs [S-002] for forums, cost management, and Copilot settings; the Microsoft 365 admin center has no official icon and is shown as a labeled box.

**Caption**: Shows which forum decides, which administrative role applies the decision, and where it is recorded.

**Description**: Business-unit review escalates to the design authority and publishing board, which escalates High-tier requests and exceptions to the AI council. A Global Administrator applies council decisions that need tenant-wide privileges in cost management. An AI Administrator applies board decisions in the Agent 365 registry and Copilot settings. The operations review uses the AI Reader role to read the registry.

**Sources**: [S-002], [S-005], [S-006], [S-064], [S-073], [S-082], [S-089], [S-095].

## Security, governance, and measurement implications

AI Administrator cannot configure Conditional Access or access package policies [S-086]; route those to [Security, compliance, and responsible AI](../05-security-compliance-responsible-ai/index.md). Decision times and overdue recertifications feed [Monitoring and improvement](./monitoring-and-improvement.md).

## Known limitations and status

- Roles and permissions change; verified 2026-11-16 [S-089], [S-095].
- The forum calendar and decision times are North Star defaults, adjustable; governance forums for Copilot are not documented by Microsoft (verified 2026-11-16).

## Deferred detail

- Deferred: forum agenda and minutes templates (deepen in 04-governance-operating-model)
- Administrative roles and control configuration: [Identity and access](../05-security-compliance-responsible-ai/identity-and-access.md)

## Related sections

- [Governance operating model overview](./index.md)
- [Governance operating model](./operating-model.md)
- [Approvals and exceptions](./approvals-and-exceptions.md)
- [Spending policy patterns](../03-licensing-and-cost/spending-policy-patterns.md)

## References

- [S-002] Microsoft 365 architecture diagram templates and icons: https://learn.microsoft.com/en-us/previous-versions/microsoft-365/solutions/architecture-icons-templates
- [S-005] Azure icons – Azure Architecture Center: https://learn.microsoft.com/en-us/azure/architecture/icons/
- [S-006] Manage Copilot Cowork for your organization: https://learn.microsoft.com/en-us/copilot/cowork/cowork-admin-governance
- [S-064] Set up usage-based billing for Copilot Credits: https://learn.microsoft.com/en-us/copilot/implement/usage-based-billing-copilot-credits-setup
- [S-073] Microsoft Power Platform icons: https://learn.microsoft.com/en-us/power-platform/guidance/icons
- [S-082] Agent Registry in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview
- [S-086] Governance and Lifecycle actions for agents available in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions
- [S-089] Agent management roles and permissions in Microsoft 365 admin center: https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-roles-perms
- [S-095] Microsoft Entra built-in roles: https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/permissions-reference
