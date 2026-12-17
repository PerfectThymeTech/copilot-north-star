# Contract: section 04 Agent 365 settings baseline

`docs/04-governance-operating-model/agent-365-settings.md` follows the
[section subpage](../../002-licensing-cost-management/contracts/section-subpage.md)
and [contributing conventions](../../../docs/contributing.md#conventions).
Use `diagram-style: reference`, a dated review, glossary roles, a one-sentence
length justification if needed and a link back to the overview.

## Key considerations

Explain the reading order and link each part of a [logical row](../data-model.md#register)
by key. Use one table per `###` heading, with the following columns in order.
Use `Agent 365: ` as the heading prefix. No raw pipes in cell text.

| Heading suffix | Columns |
| --- | --- |
| Settings, Policies, Requests, Actions, Roles (five separate tables) | Key, Name, Path, Options, Microsoft default, Foundation, Controlled pilot, Production, Scale, Tier, Role, License, Status, Sources |
| Rationale | Key, Why, Trade-off, Deviate when, Deviation approver |
| Prerequisites | Key, Portal, Prerequisite role, Setup, Lowest tier, Fallback |
| Decisions | Key, Preconditions, Decision approver, Effect |
| Permissions | Key, Insights, Registry, Settings, Manage, Holder, Assignment |

- Keep the displayed name and path faithful to Learn. Use *Not applicable*
  for a field with no product meaning (for example an action default), not
  for missing facts. Date “not stated on Learn”. Cite `[S-nnn]` sources
  and date the availability status. Never infer GA from silence.
- For each unsupported or disputed License or Status field, use
  `Unverified (YYYY-MM-DD); Check: …; Fallback: …` in that cell. Give the
  tenant verification step and safe alternative, cite the sources checked
  in Sources and name the field in the key's revalidation item.
- Start with an explicit Foundation value. *Same* repeats only the preceding
  stage. *Linked* points to the applicable home for each stage (S05: section
  10 at Foundation, section 06 thereafter).
  *Tier* gives the scope or unambiguous tier overrides. A rule value names
  its trigger, eligibility and cadence. Show license fallbacks beside the row
  or reference them by key. Don't treat an inaccessible control as Off.
- Use one line each for reason, cost of the choice, and exception condition
  with authority per FR-005. For a linked decision use its home, not another
  recommendation. Reference the approvals, exception and incident procedures.
- Under the tables include the timed ownerless procedure and monthly export,
  comparison, discrepancy handling and escalation in the [review model](../data-model.md#registry-review).
  Link to monitoring, section 06 catalog and section 05 data protections.
  Limit Actions to A01–A10. Describe related operations affecting scope or
  reversibility in the relevant decision's Effect, not as additional rows.

## Diagrams

Reserve the next two free section 04 IDs (currently D-04-19 and D-04-20).
One left-to-right row: Requested → Approved → Published → Operating →
Ownerless → Retired or blocked. Label the ownership-loss condition and show
reassignment back to operation; a rejected request doesn't reach publication.
Each step names its control and approver. Pair marker shape with text for
license dependency, distinguishing premium automation from a manual fallback.

Use neutral Mermaid labels and shapes first, then editable uncompressed
`diagrams/agent-365-settings.drawio.svg` with actual admin paths, actions,
official icons, boundary labels and numbered steps. Each needs a title,
legend, decision caption, description, sources and one index entry. Add alt
text and a matching Steps list for the product view. Verify grayscale and
trace every named component to the icon register and traceability view.

## Mechanical checks

Extend `tools/validate-docs.ps1` using its existing table reader and failure
reporting. Keep section 05 checks independent. Fail with the check ID and
offending heading or key:

1. **A1**: page and tables exist; headers and cell counts match; no empty
   cells. Required keys in the model exist exactly once in their table.
   Reject action keys outside A01–A10.
2. **A2**: rationale keys match the union of values keys, prerequisites match
   policies, decisions match requests and actions, permissions match roles.
   No duplicate or orphan keys.
3. **A3**: no initial *Same*; each *Linked* value has a link.
   Require a dated status, source ID and one checkbox starting `KEY:` per
   values key under `## Agent 365 settings register items` in the appendix
   revalidation checklist. Reject missing, extra and duplicate keys. For each
   *Unverified* cell require a date, nonempty Check and Fallback, and the
   affected field name in the corresponding checklist item.

Check semantic completeness, authority and product accuracy using the
[walkthroughs](../quickstart.md); a nonempty cell isn't proof of a correct value.
