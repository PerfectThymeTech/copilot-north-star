# Section 06 guide contract

Use the [subpage conventions](../../../docs/contributing.md) and the [record rules](../data-model.md). The guide is a decision and validation procedure, not vendor setup documentation.

## Reader path

1. Under Key considerations, check audience eligibility for the four experiences in FR-002 before ranking sources. Show the verification date and [S-330]. Link to the gallery, each chosen connector's deployment guidance, section 03 entitlements and section 08 on-premises and network guidance. Distinguish local recommendations from Microsoft defaults.
2. Use the exact headings `### Connector settings` and `### Setting rationale`. Join the two tables by Step. Use one physical row per step per table and no literal pipes inside cells.

   - Settings: Step, Applies to, Path, Role, Microsoft default, North Star value, Status, Sources.
   - Rationale: Step, Why, Trade-off, Deviate when, Approver.
   - Keys: Prerequisites, Selection, Create, Access, Identity mapping, Content and aliases, Semantic labels, Schema attributes, Full crawl, Incremental crawl, Discovery.
   - Use the [role for each action](../research.md#deploy-by-action-not-one-role-for-all-actions-fr-002-fr-005-fr-011013) and require an effective-rights check. The Schema attributes row must rule out `RETRIEVE` for sensitive fields, even for approved connections.

3. In Recommendations, put the immutable-access warning and recovery steps beside setup and repeat the warning in `### Pre-rollout checks`. Use Check, Owner, Method, Pass condition, Evidence with the six [validation keys](../data-model.md#validation-fr-009010-sc-004). Include both evidence paths, three rollout steps and operations. Link to section 11's scoping controls. Keep exceptions and source approvals separate from staged audiences.
4. Document the existing section 05 wave process and closure by reference. Use source-native evidence for external permissions, not an assertion that SharePoint tools scan every source. Link the section 10 Controlled pilot criterion to the checks.

## Diagrams and records

- D-06-19 (inline Mermaid) and D-06-20 (editable `.drawio.svg`): one left-to-right source → connector → index → answer flow. Place the service account and item ACLs on the appropriate steps and label the intervening checks. Describe the default source-permission path, note the "Everyone" scope substitution and exclude live lookups from the index. Include title, legend, decision caption, description, sources, alt text and numbered product steps.
- Reuse icon-register rows 115, 20, 23, 19 and 1 for Line-of-business system, Copilot connectors, Microsoft 365 admin center, Microsoft Graph index and Microsoft 365 Copilot. Use unchanged official assets and existing traceability terms. Check IDs for collisions before use.
- Link from the section 06 index and connectors and actions, section 05 oversharing remediation, section 08 reference designs and section 10 stage criteria. Link back from the guide. Retain vendor-specific steps in Deferred detail only.
- Register both diagrams, the decision (context, alternatives, consequences), sources and one `Step:` checkbox per setting under `## Connector configuration items` in the appendix. Link EP-01's existing connector-source gap to the checks. Update glossary, traceability or icon register only for new terms or variants.

## Mechanical checks

Extend `tools/validate-docs.ps1` locally using its table reader and failure reporting. Require the page, eleven unique matching step keys, populated cells, dated status, registered source IDs, one revalidation entry per key and six complete, uniquely named checks. Name the offending step or check on failure. Reuse existing link, metadata and icon validation. Use the [walkthroughs](../quickstart.md) for the meaning of a value, scope proof and least privilege; regex cannot certify these.
