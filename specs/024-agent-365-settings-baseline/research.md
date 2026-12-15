# Research: Microsoft Agent 365 settings baseline

Checked 2026-12-14 for a commercial tenant. Source IDs refer to the
[source register](../../docs/12-appendix/source-register.md). Product facts
below constrain the [human decisions](./spec.md#clarifications); they don't
turn a North Star recommendation into a Microsoft default.

## Access and feedback (FR-007, FR-008, FR-012, FR-013, FR-020)

**Decision.** Use [Agent settings, S-087](https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-settings)
for the seven entries and the label *built by external publishers*. Record
*All users* as the User access default. For category and feedback defaults,
record “not stated on Learn” with the date, rather than inferring defaults
from screenshots. Feedback sharing only routes ratings and comments to
developers. Tags are user-editable labels, not approval evidence; deleting one
removes it everywhere.

**Rationale.** S-087 hides a disabled external category; [S-083](https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-copilot-agents-integrated-apps)
describes individual management but doesn't establish an override. [Agent
requests](https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-requests)
explicitly excludes third parties from the blocked-agent access workflow.
No documented per-agent exception was found in these sources. Apply FR-007's
council exception process, not a promise that deployment bypasses category
policy. [S-485](https://learn.microsoft.com/en-us/copilot/manage/manage-agents-copilot-chat)
describes agent use and billing, not administration rights.

**Alternative rejected.** Opening the category at Production would expose
unreviewed publishers. Keep it off unless the council verifies that the
exception group cannot install or use unreviewed agents. Group scope remains
mandatory even at Scale; weekly checks detect drift, not initial access.
At Foundation, only designated maker testers in the platform test group
qualify under
[section 10](../../docs/10-roadmap-maturity/capabilities-and-controls.md#capabilities-and-controls-foundation-agent-access-enforcement)
and FR-008.

## Licenses, templates and roles (FR-009, FR-011, FR-016, FR-021)

**Decision.** [S-081](https://learn.microsoft.com/en-us/office365/servicedescriptions/microsoft-agent-365/microsoft-agent-365)
includes registry visibility and basic governance actions, including pinning,
but not conditions-based rules, templates or agent access packages. Correct
the contrary rule claim in the section 04 overview. Don't infer inclusion for
an unlisted setting from the cost of an adjacent action. [S-322](https://learn.microsoft.com/en-us/entra/identity/conditional-access/agent-id)
requires E7 or Agent 365 plus Entra P1 or Microsoft 365 E3 for agent Conditional
Access. The [section 05 role table](../../docs/05-security-compliance-responsible-ai/identity-and-access.md)
assigns Conditional Access Administrator and Identity Governance Administrator
to their respective policies. Keep those distinct from the nine Agents roles
in [S-089](https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-roles-perms).

**Rationale.** Use [S-088](https://learn.microsoft.com/en-us/microsoft-agent-365/admin/policy-template)
for the twelve locked policies and three custom additions. Some default
controls need setup; template selection isn't proof of enforcement. SharePoint
needs a tenant Copilot license and a SharePoint Administrator to create reports
or apply discovery restrictions. Entra policies must exist first, the Conditional
Access picker needs an agent identity target, and custom security attributes
need Attribute Assignment Administrator. Check actual Entra authentication.

| Source difference | How to present it |
| --- | --- |
| S-087 calls the entry Security templates; S-088 uses Templates. | Use the settings label with the alternate path in the same row. |
| S-088 says edits only affect new activations and its FAQ excludes approved agents. S-087 documents a one-time rule for existing agent identities. | Separate activation from the bulk rule. Check eligibility and effective policy after running it. Exclude blueprints and AI teammates. Record failures for manual control verification, never assume retroactive enforcement. |
| S-088 permits AI Administrator access-package work; [S-086](https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-actions) disallows configuring the policies. | Use the specialist for Entra configuration. Don't assert an AI Administrator alone can configure access packages. Recheck both sources. |
| S-088 describes custom templates but also notes preview/Frontier restrictions and unsupported custom policies; it explicitly identifies the AI teammate default as Frontier. S-086 flags real-time protection as preview. | Don't infer universal availability or a blanket status across agent types. Keep the default for the applicable type, require independent High controls and revalidate before moving controls into a custom template. |

**Alternative rejected.** A custom-only High template would depend on
uncertain availability. Manual reviews don't confer licenses or substitute
for proof that required controls work.

## Registry review and actions (FR-010, FR-014, FR-015, FR-017)

**Decision.** Use [S-082](https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-registry-overview),
*Agents > All agents > Registry > Export*, scope *All agents*. Its actions
table says CSV and its export section says Excel. Record the actual format,
scope, date and column names; don't require a fixed file extension or assume
the view's columns match. Export agents, not the separate active-user report.
Use Name, Status, Channel, Publisher, Publisher type, Version, Owner, Platform,
Date created and Last modified when present. Supplement missing facts from
the details pane and catalog. Keep separate publisher records for the same
agent. Don't collect instructions, comments or user activity in the review log.

**Rationale.** S-082 describes distinct shared and published entries, and
*Delete*, *Remove* or only *Block* depending on the record. S-086 limits owner
transfer to supported shared agents. A governance owner in the catalog isn't
necessarily an assignable product owner. Blocking doesn't revoke connected
permissions and its host coverage varies. Distinguish FR-010's two periods
from Microsoft's separate 30-day recovery window after supported soft deletion.
Use *Install* for deployment, not publication. Pin only deployed, unblocked
agents within their audience (three admin slots; allow up to six hours).
Don't generalize this delay to other settings.

The requests page distinguishes organizational submissions, updates and
activation from *Allow user to install* for blocked Microsoft agents. For the
latter, unblock before approval; higher-level settings still apply. Document
*Update pending* and *Allow activation* as contextual labels, not extra
approval workflows. Register the requests page under the next free ID.

**Alternative rejected.** A filtered count or a join on display name can
conceal missing records. A Graph integration would add a premium dependency
and duplicate EP-06's automation scope.

## Sources for first citation (T004)

Checked 2026-12-15. Register [Agent requests](https://learn.microsoft.com/en-us/microsoft-agent-365/admin/agent-requests)
for the submission and Microsoft-only install workflows. For the prerequisites
linked from S-088, add [Create an access package](https://learn.microsoft.com/en-us/entra/id-governance/entitlement-management-access-package-create)
for catalog permissions and [Custom security attributes](https://learn.microsoft.com/en-us/entra/fundamentals/custom-security-attributes-overview)
for assignment versus definition roles. Allocate free IDs with the first
citations; the Entra role reference already has S-095.
