# Identity baseline: page and validation contract

## Page and consumers

`docs/05-security-compliance-responsible-ai/identity-baseline.md` follows the [section subpage contract](../../002-licensing-cost-management/contracts/section-subpage.md). Link back to `index.md`. Justify any length above 900 words in front matter. Use the [data model](../data-model.md); distinguish a North Star recommendation from the documented mechanism and its license.

Under Key considerations or Recommendations, use these stable headings:

| Heading | Reader contract |
| --- | --- |
| Reference Conditional Access policies | One table with `Policy`, `Assignments`, `Exclusions`, `Resources`, `Conditions`, `Grant`, `Session`, `Foundation`, `Controlled pilot`, `Production`, `Scale`, `License`, `E3 fallback`, `Status and date`, `Sources`. State `None` with a reason, never a blank. Link the sign-in evidence and limitations next to the table. |
| Admin tasks | One row per task with role, read-only access, escalation, activation profile, E3 outcome and sources. Preserve the existing provider and agent identity tasks. |
| Privileged Identity Management | Key profiles to admin tasks. Give explicit 4-hour and independently approved 1-hour profiles, 12-month eligibility, quarterly review and E3 rules. |
| Consent and evidence | User consent plus workflow settings and evidence checklist at the same anchor. Include request owner, publisher, delegated vs application permissions, need for each scope, data classification and residency, least privilege, DLP and oversharing review, risk tier, decision, grant evidence, audit location and revocation owner. |
| Recommendation rationale | Key to the policy, task, activation and consent settings. Give reason, trade-off and deviation condition with named approver. Apply FR-006; never present a menu. |

Link the runbook policy and readiness sections to `#reference-conditional-access-policies`. Link both MCP hosting and connector recommendations to `#consent-and-evidence`. The identity overview, control baseline and section index point to the page. The two overview tables must not survive as duplicate definitions.

## Diagrams and traceability

Use the next free section 05 pair (currently D-05-23/24); check for collisions before allocation. Use inline Mermaid with neutral labels and `diagrams/identity-baseline.drawio.svg` with uncompressed XML, matching lane order and left-to-right reading. The following is the design for both tiers, not a second published policy table.

| Lane | Generic flow | Product labels and control mapping |
| --- | --- | --- |
| Delegated | Signed-in person → user checks → requested data | User → applicable FR-003(a,b) policies → Copilot/Cowork and Microsoft 365 data |
| App-only | Autonomous identity → approval and risk blocks → resource | Entra agent identity → FR-003(d,e) → protected API |
| Agent user | Agent account → account risk block → resource | Agent user → FR-003(f) → Microsoft 365 resource |
| Admins | Administrator → activation → admin check → portal | Admin → PIM → FR-003(c) → Microsoft 365 admin center; annotate E3 limitation |

Show policy name patterns in the product tier and equivalent short keys in the generic tier. In each, draw crossed dashed lines labeled “doesn't apply” from agent identity policy to Delegated and from All users to Agent user. Show positive paths separately. Include title, legend, decision caption, description, source IDs and product alt text. Reuse icon register assignments (Entra ID, Conditional Access, ID Protection, admin center and relevant glyphs); no custom artwork. Cross-reference each component in the traceability view. Register each diagram once.

## Mechanical checks in `tools/validate-docs.ps1`

Add scoped failures alongside the existing register checks. Reuse `Read-Text`, `Get-TableRows` and `Fail`; require the target heading and its own table, not a later table. Test each rule with the negative case in parentheses and restore the correct input.

- **I1**: page, headings, policy schema, nine required policy patterns, unique names, populated cells, valid stage states, dated status and registered source per row. Require separate all-user sign-in risk, internal High user risk remediation and guest/external High user risk block rows. Reject missing or overlapping user risk scopes, swapped grants or incorrect session controls (remove the block, omit the internal row's guest/external exclusion or swap the grants). Check emergency access on the exception policy too (replace only its Exclusions cell with `None`).
  For each device policy, check the combination as well as the control names (change only `all` to `one` in one Grant cell at a time).
- **I2**: enforce separate app-only rows On from Controlled pilot, High-risk scope includes approved agents, no unlicensed approval exclusions, and agent-user enforcement only from Production (move High risk to Production or drop the fallback).
- **I3**: every FR-009 area has an operation, task and profile keys resolve, required settings and consent evidence exist, and recommendation keys cover the rows (remove only the Teams policy operation, break a profile reference or remove a rationale). Check the three FR-011 fields in one include condition set (change only `clientApplicationsFromVerifiedPublisherOnly` to `false` without changing the summary, or split the fields across rows).
  For Standard, Group and Restricted, check MFA and business justification on every activation (change one `Required` cell to `Optional` at a time).
- **I4**: required inbound links and anchors exist in the correct sections; reject the old runbook policy table and old identity role table (remove just the connector overview link or just the guide's shared consent link before synced and live setup). Keep global identifier, citation, diagram and icon checks intact.

Manual checks in [quickstart](../quickstart.md) cover factual accuracy, diagram meaning, readability and decision quality; do not match whole prose sentences in the validator.
