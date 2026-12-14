# SharePoint control page contract

Use the [section page conventions](../../../docs/contributing.md#conventions)
with reference diagram style, a backlink to section 05, and a one-sentence
length justification if over 900 words. Put the register under Key
considerations and `### Site remediation runbook` under Recommendations.
The stable evidence target is `sharepoint-oversharing-controls.md#site-remediation-runbook`.

## Tables

Exact level-three headings and ordered columns (semicolon separates columns):

| Heading | Columns |
|---|---|
| Control register | Control; Wave step; Path; PowerShell; North Star use; Removal; License; Status; Sources |
| Tenant sharing defaults | Setting; Path; PowerShell; Microsoft default; North Star value; Site override; Sources |
| Lifecycle policy plan | Control; Foundation; Controlled pilot; Production; Scale; Threshold; Active action; Simulation reviewers |
| Rationale and deviations | Setting; Why; Trade-off; Deviate when; Approver |
| Branch controls | ID; Control or command; Runbook step |

- Control keys: Restricted Content Discovery, Restricted SharePoint Search,
  Restricted Access Control (distinguish SharePoint and OneDrive within the
  row), Data access governance reports, Site access review, Site ownership,
  Inactive sites, Site attestation, Block download, Content management
  assessment, SharePoint agent insights, Authentication context, DSPM oversharing
  assessment. App site creation is a note only. Include RCD delegation as a
  separately justified setting within the RCD row.
- Sharing keys: Default link type, Default link permission, SharePoint external
  sharing, OneDrive external sharing, Anyone link expiration, Guest expiration.
  Use “not documented on Learn” for missing cmdlets or unknown Microsoft
  defaults and explain nonapplicable operations. No empty cells.
- Fixed values apply across stages. For lifecycle controls reference the
  three matching stage rows; do not duplicate values. Include one rationale
  per control, sharing key and delegation, with concise lines for each
  independently configurable value. Distinguish deviation approval from
  AI council approval of exceptions. Cite `[S-nnn]` and date control status
  `YYYY-MM-DD`. Revalidate each control under `## SharePoint oversharing controls`
  in the appendix checklist, with one checkbox beginning `Control name:`.

## Diagrams and checks

Use two unused sequential `D-05-nn` IDs. Put `B01`, `B02`, … on the
generic Mermaid decision edges, each once, with neutral action text.
Place Branch controls immediately below the tree, then the OneDrive note.
Number the product steps to match the runbook. Include both temporary
paths, verification, lapse and permanent access review (FR-009–013).

Extend `tools/validate-docs.ps1` with scoped checks: **O1** table headers,
nonempty fields and exact key sets; **O2** stage coverage, unique rationale
keys, dated statuses, source IDs and revalidation parity; **O3** unique
branch IDs and exact table correspondence. Report the offending key.
Use existing checks for structural metadata and link integrity. Review
meaning, precise link placement, visual neutrality and exceptions manually
using the [quickstart](../quickstart.md).
