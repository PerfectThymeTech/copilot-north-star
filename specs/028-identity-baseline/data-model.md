# Identity baseline: document model

These are Markdown records, not tenant objects. Keys must be unique within the page.

| Record and key | Required fields and relationships |
| --- | --- |
| Policy — name pattern | Subject and inclusions, exclusions, resources, conditions, grant combination, session controls, four stage states, license, E3 behavior, status, verification date and source IDs. Use `<prefix>` and tenant placeholders. |
| Access pattern — lane | Token subject → applicable policy keys → resource. Admins also reference activation. Multiple patterns per agent are possible; evaluate each separately. |
| Admin task — operation | Least-privileged role, read-only scope or documented absence, escalation condition and reason, activation profile, E3 outcome and sources. Split operations requiring different roles. |
| Activation profile — profile name | Assignment type and expiry, maximum activation, MFA, justification, approval flag, approvers, review cadence and license fallback. Each privileged task references one profile; read-only tasks must not imply grant authority. |
| Consent setting — setting name | Value, reviewers, decision owner, grant role, evidence and sources. Workflow setup and permission grants reference separate admin tasks. |
| Recommendation — record key and setting | One value per applicable stage; one line each for enterprise reason, trade-off and deviation condition with approver. Shared reasons may reference a named group of settings only if they apply to every member. |

## Stage and license rules

Apply license checks before stage states. `Report-only` records impact but does not enforce. The platform owner and security and compliance reviewer check report-only evidence before switching to `On`. `Not created` is not a successful enforcement result.

| Policy family | Foundation | Controlled pilot | Production | Scale |
| --- | --- | --- | --- | --- |
| User device, admin, all-user sign-in risk (separate rows) | Report-only | On | On | On |
| High user risk: internal users only → Require risk remediation (MFA strength, Every time) | Report-only | On | On | On |
| High user risk: all guests and external users → Block (no session control) | Report-only | On | On | On |
| App-only approval and High risk (separate rows) | Report-only | On | On | On |
| Agent user, Medium and High | Report-only | Report-only | On | On |
| Time-limited exception | Not created | Not created | Not created | Not created |

- Exceptions are absent by default. A recorded exception supplies owner, rationale, compensating controls, scope and expiry under [section 04](../../docs/04-governance-operating-model/approvals-and-exceptions.md). Review report-only impact before enabling, remove the exception at expiry and restore baseline coverage. A separate grant does not override a matching block.
- E3 without P2: user risk and sign-in risk rows are *Not created*; weekly manual review. Without Agent 365 or E7, agent policies are *Not created*; registry and sponsor review are not equivalent protection.
- E3 plus Agent 365 without agent risk licensing: no agent users; both agent risk rows *Not created*. Keep the app-only approval block **On without exclusions** from Controlled pilot. Add approved exclusions only while the independent High-risk block is On; withdraw them if enforcement stops.
- E3 without PIM: manual quarterly review of named active non-Global Administrator assignments. Mark routine Global Administrator tasks **blocked** until licensed; then require MFA, justification, independent approval and at most one hour. Never substitute emergency accounts.
- Consent request: submitted → reviewer checks evidence → required governance approval → authorized grant or denial. An ungranted request expires after 14 days. Review membership, council approval and Entra grant authority are distinct.
