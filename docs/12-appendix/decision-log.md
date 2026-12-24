# Decision log

Architecture and policy decisions, including differences found between the researcher's draft and official Microsoft documentation. Format: see the decision-record contract in the feature specification (`specs/001-north-star-docs-foundation/contracts/decision-record.md`). Official sources win over the draft.

## DR-001 – Inline Mermaid for generic diagrams

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: Generic (vendor-neutral) diagrams need an editable text source that renders on GitHub without a build step.
- **Options considered**: Mermaid inline; PlantUML; draw.io for all diagrams; image-only diagrams.
- **Decision**: Mermaid fenced blocks inline in the section page.
- **Consequences**: Diffs are readable and no toolchain is needed; layout control is limited.
- **Affects**: all sections
- **Sources**: [S-001]

## DR-002 – draw.io `.drawio.svg` for product-specific diagrams

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: Product-specific diagrams need official icons and an editable source stored with the exported image.
- **Options considered**: Visio plus exported PNG; Mermaid with icon fonts; separate `.drawio` and `.svg` files; `.drawio.svg`.
- **Decision**: `.drawio.svg` files (SVG embedding uncompressed draw.io XML), authored with the draw.io VS Code extension.
- **Consequences**: One file is both source and image, so they cannot drift; embedded icons increase file size.
- **Affects**: all sections
- **Sources**: [S-002], [S-003], [S-005]

## DR-003 – Copilot Studio excluded from the design basis

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The researcher's draft includes Copilot Studio guidance (for example zone-based environments). The North Star scope is Microsoft 365 Copilot and Copilot Cowork.
- **Options considered**: Keep the draft's Copilot Studio guidance; reframe it for in-scope products; remove it.
- **Decision**: Copilot Studio content from the draft is removed or reframed as an out-of-scope note. Risk-tiering principles are reused for in-scope extension types.
- **Consequences**: No design guidance depends on Copilot Studio; scope statements may mention it.
- **Affects**: 01, 04, 06
- **Sources**: [S-001]

## DR-004 – Researcher's draft used as input only

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft is useful structure but warns about fast-changing terminology and mixes in out-of-scope content.
- **Options considered**: Copy verbatim; use as input and re-verify; ignore.
- **Decision**: Reuse structure (design areas, layers, maturity stages, KPI dimensions, lifecycle) and re-verify every fact against official sources. Divergences are recorded here.
- **Consequences**: Extra verification effort; fewer unverified claims.
- **Affects**: all sections
- **Sources**: [S-001]

## DR-005 – Official icon sets stay local and are never committed

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: Microsoft permits icon use in architecture diagrams and documentation under terms (no modification). The icon sets are large.
- **Options considered**: Commit the sets; embed icons only in the diagrams that use them and keep the sets local.
- **Decision**: Keep icon sets in the ignored `docs/assets/icons/`; each diagram embeds only the icons it uses. Where no official icon exists, use a labeled neutral shape and record the gap.
- **Consequences**: The repository stays small; diagrams are self-contained.
- **Affects**: all diagrams
- **Sources**: [S-002], [S-003], [S-004], [S-005]
- **Amended by**: DR-141 (2026-11-30)

## DR-006 – Concise recommendations with inline notes

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: Constitution v1.2.0 asks for concise recommendations focused on the core recommendation.
- **Options considered**: A required assumptions-and-trade-offs heading on every page; short inline notes only where material.
- **Decision**: Recommendations are short; assumptions, trade-offs, alternatives, and cost implications are noted in one sentence only where material.
- **Consequences**: Pages stay focused; reviewers check materiality.
- **Affects**: all sections
- **Sources**: [S-001]

## DR-007 – Learn product naming has drifted from the glossary names

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: Microsoft Learn (S-020, S-022, S-040) now calls the app "Microsoft Copilot", the chat "Microsoft Copilot Chat", and distinguishes "Copilot Chat (Basic)", "Microsoft 365 Copilot (Basic)", and "Microsoft 365 Copilot (Premium)". The glossary and researcher's draft use "Microsoft 365 Copilot" and "Copilot Chat". Other Learn pages (S-025, S-044) still use "Microsoft 365 Copilot".
- **Options considered**: Switch all pages to "Microsoft Copilot"; keep glossary names and note the drift; use both.
- **Decision**: Keep "Microsoft 365 Copilot" and "Copilot Chat" as canonical names, record the Learn naming in the glossary and in each page's limitations, and revisit at the next revalidation.
- **Consequences**: Consistent names across the docs; the glossary and section 03 must reflect the Basic and Premium license wording when licensing is verified.
- **Affects**: 01, 02, 03, glossary
- **Sources**: S-020, S-022, S-040

## DR-008 – Microsoft Agent 365 described as both observability and control plane

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The Agent 365 overview (S-024) calls it "the observability platform for AI" built on management, governance, security, and business-value pillars; the glossary calls it "the control plane for agent inventory and lifecycle management". The Learn page text for the product page is titled "The Control Plane for Agents".
- **Options considered**: Place Agent 365 in Observability; place it in the Control plane; split by capability.
- **Decision**: Place Microsoft Agent 365 in the Control plane (agent registry, governance, security) and cite its business-value views as inputs to Observability.
- **Consequences**: Control plane keeps a single owner product for agent inventory; Observability depends on Agent 365 views plus Purview audit.
- **Affects**: 01, 02, 04, 09
- **Sources**: S-024

## DR-009 – Generic diagrams in section 02 use glossary component names

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The brief asks for vendor-neutral generic diagrams but also for identical component names across layers, including names such as "Microsoft 365 Copilot experience".
- **Options considered**: Neutral names in generic diagrams with a mapping table; canonical component names in all diagrams.
- **Decision**: Use the canonical component names in every diagram and keep neutral wording in the capability descriptions only.
- **Consequences**: Names stay identical across layers; vendor neutrality is limited to capability labels. Layers 4 and 5 are text views without their own diagram.
- **Affects**: 02
- **Sources**: S-020, S-021

## DR-010 – Cowork access and license prerequisites differ between Learn pages

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: S-006 and S-045 state that a spending policy selecting Cowork grants access; S-020 states Cowork requires a Microsoft 365 Copilot license and an assigned usage-based billing policy. Researcher's draft agrees that Cowork is funded by usage-based billing.
- **Options considered**: Describe Cowork access as license-based; as spending-policy-based; as both.
- **Decision**: Section 01 and 02 describe Cowork access as granted by a spending policy [S-045] and defer the license prerequisite to section 03 for verification.
- **Consequences**: Section 03 must reconcile the two statements.
- **Affects**: 02, 03
- **Sources**: S-006, S-020, S-045

## DR-011 – Licensing terminology: add-on versus Basic and Premium

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft states that newer Learn pages describe Copilot Chat (Basic), Microsoft 365 Copilot (Basic) and Microsoft 365 Copilot (Premium), while other pages still use "Microsoft 365 Copilot add-on". The glossary marks "Copilot add-on" as older wording.
- **Options considered**: (1) Treat "add-on" as deprecated. (2) Use Basic/Premium only and ignore "add-on". (3) Use Basic/Premium, state that "add-on" wording coexists, and send readers to Product Terms.
- **Decision**: Option 3. Verified on 2026-11-13: [S-020] (page dated 2026-11-10) uses Basic/Premium yet defines Premium as having "the Microsoft 365 Copilot add-on license"; [S-061] (2026-10-19) says Copilot is "an add-on" or included with Microsoft 365 E7, and also lists Microsoft Copilot Business (up to 300 users). The draft's observation is confirmed, and "add-on" is not retired. Section 03 tells readers to validate commercial terms against Product Terms, the service description and the pricing page.
- **Consequences**: The glossary note on "Copilot add-on" must be reworded; the term stays in the "recognized wording" list. Learn also now titles many pages "Microsoft Copilot"; the North Star keeps "Microsoft 365 Copilot" as the canonical product name.
- **Affects**: 03, glossary, all sections naming licenses.
- **Sources**: [S-020], [S-061]

## DR-012 – Cowork billing and spending-policy claims

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft states Cowork needs a Microsoft 365 Copilot license plus usage-based billing, that a spending policy is both access grant and cost control, that a tiny limit does not deny access, that users must be removed from all Cowork-selecting policies to block access, and that auto-apply to new services is on by default.
- **Options considered**: Accept the draft as written; correct it to the verified wording and add nuances found in Learn.
- **Decision**: All five claims are confirmed by [S-006], [S-020], [S-062], [S-063] and [S-045] on 2026-11-13. Added or corrected: (a) limit enforcement is asynchronous, so tasks can start after a limit is reached; (b) Microsoft requires at least 2,000 credits per user per month in a policy; (c) the agent-based access control (All agents > Cowork) from Frontier and preview is deprecated, and Cowork is generally available, whereas the draft lists Frontier and preview risk generically; (d) prepaid credits are consumed before pay-as-you-go. The draft's 50/75/90 percent alert thresholds and its monthly budget envelopes are the draft's recommendations, not Microsoft guidance, and are not carried into the page as Microsoft facts. The draft's Copilot Studio and custom-engine billing rows are out of scope and not used.
- **Consequences**: Section 03 cites these facts; thresholds are left to tenant design.
- **Affects**: 03, 09
- **Sources**: [S-006], [S-062], [S-063], [S-045]

## DR-013 – Microsoft Agent 365 as a required control-plane component: availability and licensing

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft lists Microsoft Agent 365 only as "where licensed and adopted" and flags its availability for revalidation. The specification requires it as a required control-plane component for agent and skill inventory and lifecycle management, with status labeled and dated (FR-007).
- **Options considered**: (1) Keep it optional as in the draft. (2) Require it and treat the license as a prerequisite for all features. (3) Require it, and separate the baseline that Learn lists as included with Microsoft 365 plans from the features that need a separate license.
- **Decision**: Option 3. Verified on 2026-11-13: [S-024] (dated 2026-11-11) says Agent 365 is generally available for the Commercial segment on a per-user basis and that at least one user must hold a qualifying license to enable it. [S-081] (dated 2026-09-30) says it is a stand-alone subscription and is included with Microsoft 365 E7; registry inventory, basic governance actions, and lifecycle rules are included with Microsoft 365 plans, while policy templates, observability, tenant-wide tool control, the Graph API, and Entra, Purview, Defender and Intune extensions need Agent 365 or E7/G7. Some items are not in GCC, and FedRAMP High final authorization is pending as of 2026-10-01. Section 04 labels these statuses with the date.
- **Consequences**: The North Star keeps Agent 365 required; customers confirm which tier they hold. Section 06 should reuse the same status wording. The draft's "Agent Registry where applicable" remark is confirmed by [S-082] and [S-083].
- **Affects**: 04, 06, 09, glossary
- **Sources**: [S-024], [S-081], [S-082], [S-083]
- **Amended by**: DR-117 (2026-11-24)

## DR-014 – Role names in the responsibility allocation

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft's allocation uses columns "AI/platform team", "Security/compliance", "Business owner", "Maker/developer", and "Operations/support".
- **Options considered**: Keep the draft columns; map to the glossary's canonical roles.
- **Decision**: Use the nine canonical glossary roles, adding AI council, program lead, enterprise architect, and adoption champion, and add rows for exceptions and roadmap, adoption, and measurement. Each activity keeps exactly one accountable role.
- **Consequences**: The allocation can be validated against the glossary; the draft's "A/R" combinations are retained where one role both decides and does the work.
- **Affects**: 04, 06
- **Sources**: Draft (S-001), glossary

## DR-015 – Purview support matrix for Cowork: draft confirmed, with additions

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft states that for Cowork, Purview supports DSPM, audit, sensitivity labels, encryption, DLP, Insider Risk Management, communication compliance, eDiscovery and lifecycle management; that data classification and Compliance Manager are unsupported; and that Cowork activity does not appear in the Apps and agents dashboard or AI observability page but does appear in Activity Explorer.
- **Options considered**: Accept as written; correct against Learn and add other support gaps found.
- **Decision**: Every draft claim is confirmed by [S-100] (page dated 2026-11-09, verified 2026-11-13). Additions recorded in section 05's Known limitations: user-defined permission labels are not supported for label inheritance on Cowork-created content, no label is applied for files over 50 MB or when the label is unavailable to the user; the DLP external-email restriction is preview and described only for Copilot and Copilot Chat [S-101]; Copilot Managed Runtime is labeled preview [S-006]; Cowork's at-rest residency commitment covers 15 listed countries or regions [S-105]. The draft gave residency only generically.
- **Consequences**: The matrix is volatile; the revalidation checklist should keep "Purview support matrix for Cowork" with the page date 2026-11-09.
- **Affects**: 05, 09, 10, revalidation checklist
- **Sources**: [S-100], [S-101], [S-105], [S-006]

## DR-016 – Responsible AI shared responsibility wording

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft presents a table of Microsoft platform responsibilities and customer responsibilities, including "manifest/runtime validation where supported" and "service feedback and continuous improvement".
- **Options considered**: Carry the table unchanged; carry only what the sources support.
- **Decision**: Section 05 keeps three rows supported by [S-110] and [S-006] (platform safety, evaluation and transparency documentation; disclosures and action approval; customer use-case choice, impact assessment, human-review rules, monitoring). Manifest and runtime validation is not carried because it was not verified in this section; it belongs to the extensibility section.
- **Consequences**: Plugin and skill validation claims are deferred to section 06.
- **Affects**: 05, 06
- **Sources**: [S-110], [S-006]

## DR-017 – Plugin contents differ between sources

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft states Cowork plugins are Microsoft 365 app packages containing skills, connectors, or both. Learn confirms this for Cowork [S-125, S-126]. The general Microsoft 365 Copilot plugin overview additionally lists declarative agents and MCP integration as plugin capabilities [S-042].
- **Options considered**: Use the draft's two-part definition everywhere; use the broader definition everywhere; scope the definition by host.
- **Decision**: Scope by host: in Cowork a plugin contains skills, connectors, or both; in other Microsoft 365 Copilot experiences it can also include supported declarative agents and MCP integration. Do not assume every capability is available in every host.
- **Consequences**: The decision guide states host and packaging per row; builders must confirm host support before committing to a package design.
- **Affects**: 02, 06, glossary (plugin)
- **Sources**: [S-042], [S-125], [S-126]

## DR-018 – Connector means two different things

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft defines a connector as external data or tool access "including supported remote MCP patterns". Learn separates Cowork connectors (remote MCP servers in `agentConnectors`) from Copilot connectors (synced into Microsoft Graph or federated), and treats MCP servers as a distinct plugin capability from Copilot connectors in the Microsoft 365 Copilot plugin model [S-123, S-124, S-125].
- **Options considered**: Keep one "connector" term; split into Cowork connector and Copilot connector.
- **Decision**: Keep "connector" as the glossary term but always qualify it (Cowork connector = remote MCP server; Copilot connector = synced or federated) when the difference matters.
- **Consequences**: Avoids implying that Copilot connectors and remote MCP servers have the same behavior, authentication, or governance.
- **Affects**: 02, 06, 08, glossary (connector)
- **Sources**: [S-123], [S-124], [S-125]

## DR-019 – "No-code agent" is not a separate Learn agent type

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft and glossary list the no-code agent next to the declarative agent. Learn describes Agent Builder as the tool that builds declarative agents; "declarative" and "custom engine" are the two documented approaches [S-025, S-131].
- **Options considered**: Drop the term; present it as a separate type; keep it as a maker-built subset of declarative agents.
- **Decision**: Keep "no-code agent" as the North Star name for a declarative agent that a maker builds in Agent Builder, and state this equivalence in the decision guide and D-06-03.
- **Consequences**: Triage can distinguish maker-built from developer-built agents for tiering without implying a separate Microsoft product category. The glossary row for "no-code agent" should note the source is [S-131], not the draft.
- **Affects**: 06, glossary (no-code agent, declarative agent)
- **Sources**: [S-025], [S-131]

## DR-020 – Agent hosting and Copilot Studio removed from the draft's agent guidance

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft says agents are built with Agent Builder, Copilot Studio, or a custom-engine approach, and the triage ladder ends with "Copilot Studio/custom engine". Copilot Studio is out of scope, and Learn describes custom-engine agents as needing their own orchestration, models, and hosting [S-025].
- **Options considered**: Keep the draft's wording; reframe; remove.
- **Decision**: The ladder ends with the custom-engine agent only; Copilot Studio is stated as out of scope. Custom-engine tooling is described by the pro-code approach in Learn.
- **Consequences**: Consistent with DR-003; no design guidance depends on Copilot Studio.
- **Affects**: 06
- **Sources**: [S-025]

## DR-021 – Skill reuse and portability limits are narrower than the draft implies

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft says skills are reusable and notes portability differs by host. Learn is more specific: skills attached to declarative agents via Agent Builder or Agents Toolkit cannot be reused across agents, and Copilot Chat skills use a separate upload path with different limits [S-121, S-132, S-133]. Cowork skills use the Agent Skills open standard and plugin skills cannot override built-in skills of the same name [S-125].
- **Options considered**: Treat skills as universally reusable; record host-specific reuse limits.
- **Decision**: The decision guide and catalog practice record target host and reuse constraints per skill; reuse means reuse of the SKILL.md content under the target host's packaging rules, not the same package everywhere.
- **Consequences**: Catalog entries require a supported-hosts field; tests run per host.
- **Affects**: 06, 08
- **Sources**: [S-121], [S-125], [S-132], [S-133]

## DR-022 – Known limitations re-verified (draft status confirmed)

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft listed: wiqd CLI preview, Information Barriers unsupported for plugin and skill management and sharing, API-key authentication not yet available in Cowork, and MCP confirmation rolling out progressively.
- **Options considered**: Copy the draft statements; re-verify each on Learn and add status and date.
- **Decision**: All four were confirmed on 2026-11-13 on [S-125] (wiqd CLI also on [S-025]); Information Barriers also on [S-126] and [S-132] with the added detail that end users cannot add skills to declarative agents they create in IB tenants. Additional verified limits were added: no Cowork mobile support for custom plugins, no single tenant setting to disable plugin sharing, and Agent Builder limits.
- **Consequences**: Limits are time-bound and belong on the section 06 revalidation list.
- **Affects**: 06, 12 (revalidation checklist)
- **Sources**: [S-125], [S-126], [S-025], [S-131], [S-132]

## DR-023 – Certification tiers are a North Star design, not a Microsoft classification

- **Status**: superseded (by DR-050)
- **Date**: 2026-11-13
- **Context**: The draft names personal, departmental, and enterprise or high-impact tiers; no Learn page defines tiers. Learn does define related controls: administrator approval for organization-wide Cowork plugin publication [S-126] and registry-based governance [S-127].
- **Options considered**: Present tiers as Microsoft guidance; present as a North Star design.
- **Decision**: Present the tiers as a North Star design and align their evidence to documented Microsoft controls.
- **Consequences**: Tier evidence can be adjusted by the AI council without conflicting with Microsoft documentation. Source [S-001] is draft-only for the tier names.
- **Affects**: 04, 06
- **Sources**: [S-001], [S-126], [S-127]

## DR-024 – Viva Engage (not Teams) as the verified champion and community channel

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The task suggested champion and community channels in Microsoft Teams or Viva Engage if verified. No Microsoft Learn page was found documenting a Teams-based champion community; Microsoft Learn documents a prebuilt Copilot adoption community in Viva Engage.
- **Options considered**: Teams channel; Viva Engage Copilot adoption community.
- **Decision**: Diagram and text use the Viva Engage Copilot adoption community. Teams is not claimed as a champion channel.
- **Consequences**: Tenants without Viva Engage need another channel; this is not assessed.
- **Affects**: 07
- **Sources**: [S-140]

## DR-025 – Microsoft Learn now names the product "Microsoft Copilot" (formerly Microsoft 365 Copilot)

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: Learn pages (requirements, overview, dashboard, reports) use "Microsoft Copilot" and "Microsoft Copilot Chat"; the connector and plugin pages still use "Microsoft 365 Copilot". The glossary uses "Microsoft 365 Copilot" and "Copilot Chat".
- **Options considered**: Switch all docs to the new name; keep glossary names and note the rename.
- **Decision**: Sections 07 and 08 keep the glossary names and record the rename in Known limitations (section 08). The glossary owner should decide whether to adopt "Microsoft Copilot" as the preferred name.
- **Consequences**: Reader-facing names may differ from some Learn page titles until the glossary is updated.
- **Affects**: all sections, glossary
- **Sources**: [S-141], [S-142]

## DR-026 – Draft's reference to Copilot Studio analytics not used

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft's measurement text and S-142 mention Copilot Studio analytics.
- **Options considered**: Include; exclude.
- **Decision**: Excluded per scope; section 07 cites only admin center, Viva Insights, and Viva Pulse reporting.
- **Consequences**: None for scope.
- **Affects**: 07
- **Sources**: [S-142]

## DR-027 – Draft's adoption claims (+30% active days with community) not used

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: A web summary cited a usage uplift for community members; it is not on a verified Microsoft Learn page.
- **Options considered**: Cite; omit.
- **Decision**: Omitted.
- **Consequences**: None.
- **Affects**: 07
- **Sources**: [S-140]

## DR-028 – Product naming on Microsoft Learn differs from the glossary

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: Learn pages dated November 2026 state that Microsoft 365 Copilot is now named Microsoft Copilot and Copilot Chat is now named Microsoft Copilot Chat (primary URL copilot.cloud.microsoft). Connector and plugin pages still say Microsoft 365 Copilot.
- **Options considered**: Adopt the new names across docs; keep the glossary names with a note.
- **Decision**: Keep glossary names in sections 07 and 08 and note the rename in Known limitations; the glossary owner should decide at merge.
- **Consequences**: Possible reader confusion until aligned.
- **Affects**: all sections, glossary
- **Sources**: [S-160], [S-020]

## DR-029 – Work IQ API usage is independent of Microsoft 365 Copilot licensing

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft treats Work IQ only as a grounding layer. Learn also documents Work IQ API endpoints (A2A, remote MCP, REST) with usage-based billing independent of Copilot licensing.
- **Options considered**: Describe grounding only; describe grounding and API access.
- **Decision**: Both are mentioned; licensing and cost detail is deferred to section 03.
- **Consequences**: Section 03 should cover Work IQ usage-based billing.
- **Affects**: 03, 08
- **Sources**: [S-043]

## DR-030 – Copilot Studio excluded from the integration patterns

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: Draft and some Learn pages (for example requirements) mention agents built in Copilot Studio.
- **Options considered**: Include as an agent source; exclude.
- **Decision**: Excluded per scope; patterns use plugins, declarative agents, connectors, and MCP.
- **Consequences**: None for scope.
- **Affects**: 08
- **Sources**: [S-160], [S-042]

## DR-031 – Cowork and Purview dashboard gap confirmed and made precise

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft says Cowork activity does not yet appear in the Purview Apps and agents dashboard or AI observability page, although it appears in Activity Explorer. The task brief asked to confirm or correct this.
- **Options considered**: Keep the draft statement as written; correct; confirm with detail.
- **Decision**: Confirmed on 2026-11-13 against the Purview Cowork page [S-100]. Cowork interactions display in activity explorer (AI activities tab) but not in the Apps and agents dashboard or the AI observability page; data classification and Compliance Manager are also marked unsupported for Cowork. The page does not say "yet" or give a date, so the section states the gap as current and lists it for revalidation.
- **Consequences**: Security KPIs for Cowork rely on audit and activity explorer, not those dashboards. The item belongs on the revalidation checklist (Purview support matrix).
- **Affects**: 05, 09, 12 (revalidation checklist)
- **Sources**: [S-100]

## DR-032 – Copilot Studio analytics removed from the measurement source list

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft says to use admin reports, Copilot Dashboard and Copilot Analytics, Copilot Studio analytics, Purview, and Cost Management together. Learn lists Power Platform and Copilot Studio analytics as a fourth reporting source [S-142].
- **Options considered**: Keep it; replace with the Microsoft Agent 365 agent registry; omit.
- **Decision**: Omit Copilot Studio analytics (out of scope, DR-003). The combined set is admin center reports, the Copilot Dashboard in Viva Insights, Microsoft Purview, Cost Management, and the agent registry [S-024].
- **Consequences**: Agent-level analytics built on Copilot Studio are not covered by this North Star.
- **Affects**: 09
- **Sources**: [S-142], [S-024]

## DR-033 – KPI table formalized and "Quality/RAI" renamed

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft gave leading and outcome examples per dimension in prose. The spec (FR-013) requires KPI dimensions with leading and outcome indicators, data sources, coverage gaps, and review cadence. The draft names a dimension "Quality/RAI", while the spec lists "quality".
- **Options considered**: Keep the draft layout; use one table with one leading and one outcome KPI per dimension and stable ids.
- **Decision**: One table with ids (for example ADO-L, ADO-O) so that maturity exit criteria can reference them; the dimension is "quality" and responsible AI evidence is covered in section 05.
- **Consequences**: Section 10 references KPI ids. Thresholds stay organization-specific and deferred.
- **Affects**: 09, 10
- **Sources**: [S-001]

## DR-034 – Product naming for reports and the cost dashboard

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft says "Cost Management" and "Copilot Analytics". Learn places Copilot Credit cost management in the Microsoft 365 admin center under Copilot > Cost Management [S-065], names the analytics experience the Microsoft Copilot Dashboard in Viva Insights [S-141], and calls the Cowork consumption view the Consumption Dashboard in Insights [S-184]. Page titles also vary between Microsoft Copilot, Microsoft 365 Copilot Cowork, and Copilot Cowork [S-100].
- **Options considered**: Use the draft names; use the Learn names with a qualifier.
- **Decision**: Use "Cost Management (Copilot Credits) in the Microsoft 365 admin center", "Copilot Dashboard (Viva Insights)", and "Consumption Dashboard in Insights". The glossary term "Copilot Cowork" is unchanged. The diagram uses the Azure Cost Management icon only as a visual cue and the legend says so, because no official icon exists for the admin center dashboard.
- **Consequences**: The glossary should add Copilot Dashboard and Copilot Credits. Readers must not confuse the admin center dashboard with Azure Cost Management.
- **Affects**: 03, 09, glossary
- **Sources**: [S-141], [S-184], [S-100], [S-065]
- **Amended by**: DR-141 (2026-11-30)

## DR-035 – Cowork Value tab is a Frontier preview and assisted hours are directional

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft does not mention the Cowork Value tab. Learn labels it Frontier preview and says assisted hours are an estimate, not a measurement of time saved or realized value [S-180].
- **Options considered**: Use assisted hours as the Cowork business-value KPI; use it only as a directional input.
- **Decision**: Use assisted hours only as a directional input to the business-value outcome KPI (VAL-O); business owners supply realized-value evidence.
- **Consequences**: VAL-O relies on business owner evidence at Production and above.
- **Affects**: 09, 10
- **Sources**: [S-180]

## DR-036 – Agents usage report availability not verified

- **Status**: superseded (by DR-075)
- **Date**: 2026-11-13
- **Context**: The Copilot release notes of 2026-11-04 describe a new agents usage report in the admin center using "will be available" wording and a roadmap id [S-220].
- **Options considered**: Treat as available; treat as announced.
- **Decision**: Treat as announced; the reuse outcome KPI (REU-O) lists it as a source with that status label.
- **Consequences**: Revalidate before relying on it.
- **Affects**: 09, 12
- **Sources**: [S-220]

## DR-037 – Five maturity stages kept; presented as a North Star design with evidence gates

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft defines Foundation, Controlled Pilot, Production, Scale, and Agentic Enterprise with objectives, controls, KPIs, and exit criteria. No Microsoft source defines a maturity model, and the draft's stage content mixes Copilot Studio-era assumptions (for example Copilot Studio ALM) that are out of scope.
- **Options considered**: Reuse the draft verbatim; rebuild around a Microsoft framework; keep the five stages and rework content against verified Microsoft controls.
- **Decision**: Keep the five stages, with stage names in sentence case ("Controlled pilot", "Agentic enterprise"). Rework controls to verified Microsoft capabilities, add explicit entry criteria equal to the previous stage's exit criteria, a Foundation entry criterion (sponsor and program lead named), KPI ids from section 09 in exit criteria, and an evidence pack with an AI council gate decision. Thresholds are set at stage entry.
- **Consequences**: Exit criteria are testable but need organization-specific thresholds, which are deferred. The stage model must not be presented as Microsoft guidance.
- **Affects**: 04, 09, 10
- **Sources**: [S-001], [S-006], [S-100]
- **Amended by**: DR-113 (2026-11-24)

## DR-038 – "Kill switch" mapped to verified controls

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft requires a kill switch from Scale and Agentic enterprise. Learn documents two relevant controls: removing a user from every spending policy that selects Cowork removes access [S-006], and Microsoft Agent 365 can block a risky agent [S-024].
- **Options considered**: Keep "kill switch" as a generic term; name the verified controls.
- **Decision**: State the requirement as "a tested way to block an agent or remove Cowork access" and name the two documented mechanisms in section 10 and the diagram.
- **Consequences**: Other extension types (for example plugins) rely on admin allow and block controls in section 06.
- **Affects**: 04, 06, 10
- **Sources**: [S-006], [S-024]

## DR-039 – Draft control "spending disabled except approved groups" restated against Learn

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft says spending disabled except approved groups at Foundation. Learn states that a spending policy is an access control, not only a budget, that a low credit limit does not block access, and that the agent-based access control from Frontier and preview is deprecated [S-006, S-063].
- **Options considered**: Keep the wording; restate as spending policy scope.
- **Decision**: Restate as "Cowork access limited to approved groups through a spending policy", scoped by Microsoft Entra security groups.
- **Consequences**: Confirms the draft and removes the implication that a limit alone controls access.
- **Affects**: 03, 04, 10
- **Sources**: [S-006], [S-063]

## DR-040 – Pilot and rollout rings use Microsoft's audience-based release model

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft mentions rings and a continuous model and feature documentation watch but names no Microsoft mechanism. Learn documents an audience-based release model: Frontier (opt-in preview), Standard release, and Deferred release (about 30 days later) [S-223, S-224].
- **Options considered**: Define generic rings only; map the process to Microsoft audiences and note scope limits.
- **Decision**: Map the pilot step to Frontier or the Standard release audience for a named group. Record that Standard and Deferred release options apply only to listed services (not Microsoft 365 Apps) and that Targeted release retires in January 2027 with a unified release preferences experience announced for November 2026.
- **Consequences**: Admin navigation may change in November 2026; the Frontier page notes that it will be updated. The items belong on the revalidation checklist (preview-to-GA transitions).
- **Affects**: 04, 11, 12 (revalidation checklist)
- **Sources**: [S-223], [S-224]

## DR-041 – Auto-apply new services added as an evaluation trigger

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft recommends turning off auto-apply for controlled populations. Learn confirms that with Auto-apply new services on, newly supported Copilot services and agents are added to a spending policy automatically, and that it is on by default [S-063].
- **Options considered**: Leave to the cost section only; reference it in the evaluation process.
- **Decision**: Keep the control in the cost and governance sections and reference it as a recommendation in section 11, because a new service can gain Cowork-adjacent access to a policy without a review.
- **Consequences**: The evaluation process includes a spending policy review whenever new services are announced.
- **Affects**: 03, 04, 11
- **Sources**: [S-063]

## DR-042 – Copilot Studio removed from monitoring guidance

- **Status**: accepted
- **Date**: 2026-11-13
- **Context**: The draft's continuous watch and Microsoft Agent 365 and Copilot Studio control availability revalidation list includes Copilot Studio. Copilot Studio is out of scope.
- **Options considered**: Keep; remove.
- **Decision**: The monitoring sources are Message center, Copilot release notes, and the Cowork what's new page; Copilot Studio is not referenced.
- **Consequences**: None for in-scope design.
- **Affects**: 11, 12
- **Sources**: [S-220], [S-221], [S-222]

## DR-043 – Reference-architecture style for section 03 product-specific diagrams

- **Status**: accepted
- **Date**: 2026-11-16
- **Context**: The licensing and cost guidance explains flows across several scopes (Microsoft 365 tenant, Microsoft 365 admin center, Azure subscription, finance). The foundation swimlane layout did not show scopes or the order of steps clearly.
- **Options considered**: Keep the swimlane layout; adopt the Microsoft reference-architecture style (white canvas, titled boundary boxes, official icons with product names, numbered steps explained below the diagram).
- **Decision**: Product-specific diagrams in section 03 use the reference-architecture style, and each one carries a numbered **Steps** list. Pages opt in with `diagram-style: reference` in the front matter, which the validator checks. Other sections keep the swimlane layout for now; evaluate the style for them when they are deepened.
- **Consequences**: Numbers and box titles carry meaning without color, which keeps diagrams legible in grayscale. Two layouts coexist until other sections are revised.
- **Affects**: 03-licensing-and-cost, 12-appendix
- **Sources**: [S-002], [S-005], [S-073]

## DR-044 – Power Platform icon set added for Microsoft Agent 365

- **Status**: accepted
- **Date**: 2026-11-16
- **Context**: Microsoft Agent 365 is a required control-plane component, and the Microsoft 365 icon set has no icon for it. The official Power Platform icon set on Microsoft Learn contains a Microsoft Agent 365 icon.
- **Options considered**: Keep a generic glyph; add the official Power Platform icon set; use community icon collections.
- **Decision**: Add the Power Platform icon set and use only its Microsoft Agent 365 icon. Its Copilot Studio icon is never used because Copilot Studio is out of scope. Community collections are not official and are excluded. No official icon exists for Microsoft 365 Copilot, Copilot Cowork, Microsoft Purview, or the Microsoft 365 admin center, so the generic glyph or labeled neutral shape rule still applies and each legend says so.
- **Consequences**: The set is kept locally in the ignored `docs/assets/icons/` folder and never committed; icons are embedded in the diagrams that use them.
- **Affects**: 03-licensing-and-cost, 12-appendix
- **Sources**: [S-073], [S-002]
- **Amended by**: DR-141 (2026-11-30)

## DR-045 – Unit-based cost models without prices

- **Status**: accepted
- **Date**: 2026-11-16
- **Context**: Prices differ by agreement, channel, and region and change over time. Stating list prices would go stale and could expose agreement details.
- **Options considered**: State list prices; use unit-based models and link to official pricing.
- **Decision**: Cost guidance uses units only (licenses, Copilot Credits, credits per task). It links to the official pricing page, and every number in an example is labeled "Illustrative example". Discount programs are agreement-specific and out of scope.
- **Consequences**: Readers apply their own prices from their agreement. Forecasts stay valid when prices change.
- **Affects**: 03-licensing-and-cost
- **Sources**: [S-061], [S-072]

## DR-046 – North Star defaults for license reclamation and spending alerts

- **Status**: accepted
- **Date**: 2026-11-16
- **Context**: Organizations need starting values for reviewing unused licenses and for budget alerts. Microsoft provides the signals (per-user last activity date in the Copilot usage report; configurable alerts in spending policies) but no recommended thresholds.
- **Options considered**: No defaults; align with the report's fixed period views (28 and 90 days); set North Star defaults.
- **Decision**: Review a license after 30 days without Copilot activity and reclaim it after 60 days unless the cost owner records a justification; both apply to the per-user last activity date. Spending policy alerts are set at 50%, 75%, and 90% of the monthly policy limit. All values are labeled "North Star default, adjustable" and are not Microsoft guidance.
- **Consequences**: Reclamation is a group membership change through group-based licensing, so it is auditable. Organizations can change the values without changing the process.
- **Affects**: 03-licensing-and-cost
- **Sources**: [S-182], [S-063], [S-068]

## DR-047 – Cost owner and finance partner roles

- **Status**: accepted
- **Date**: 2026-11-16
- **Context**: Cost decisions (budgets, spending policies, credit requests, reclamation) need accountable owners. The existing business owner role owned "funding", which overlapped with new cost responsibilities.
- **Options considered**: Assign cost duties to the business owner; add cost owner and finance partner as canonical roles.
- **Decision**: Add "cost owner" (accountable for the budget, spending policies, and license reclamation for a scope; often the business owner or a named delegate) and "finance partner" (sets the funding approach, reviews forecasts and allocation). The business owner keeps use-case value and the funding request. The full cost responsibility allocation lives on the spending policy patterns page; section 04 names the roles in one line.
- **Consequences**: Every spending policy and budget has a named cost owner. Administrative roles in the Microsoft 365 admin center stay separate from these accountability roles.
- **Affects**: 03-licensing-and-cost, 04-governance-operating-model, 12-appendix
- **Sources**: [S-064]

## DR-048 – Cost content placement in placeholder sections

- **Status**: accepted
- **Date**: 2026-11-16
- **Context**: Sections 04 to 11 are placeholders that later specifications will deepen. The cost guidance needs cost KPIs, gate evidence, and role references to have one home each without restructuring those sections.
- **Options considered**: Add new KPI ids, table columns, and sections; extend existing content minimally and keep the detail in section 03.
- **Decision**: Extend the existing COS-L and COS-O KPI definitions instead of adding KPI ids; add a short "Cost evidence:" clause to each stage's exit criteria in the roadmap stage table; add one line on cost owner and finance partner under the governance responsibility table; replace the measurement section's unit-economics deferred entry with a pointer to section 03. Purchasing channels, bundles, and Microsoft Agent 365 licensing get their own page in section 03 to keep pages within the length target.
- **Consequences**: Placeholder sections keep their structure for later specifications. Cost detail is maintained in section 03.
- **Affects**: 03-licensing-and-cost, 04-governance-operating-model, 09-measurement-kpis, 10-roadmap-maturity
- **Sources**: [S-065]

## DR-049 – Licensing and credit facts revalidated for the licensing and cost guidance

- **Status**: accepted
- **Date**: 2026-11-16
- **Context**: Rewriting section 03 re-verified the foundation statements against Microsoft Learn. Four points differ from or extend what was written on 2026-11-13.
- **Options considered**: Keep the foundation wording; update the guidance to the current Learn statements and record the differences.
- **Decision**: (1) Copilot Credits are consumed in three tiers: prepaid capacity packs, then the Copilot Credit Pre-purchase Plan (P3), then pay-as-you-go; the foundation said only "prepaid before pay-as-you-go". (2) The license options page uses "Microsoft Copilot" add-on wording and does not use Basic/Premium; the service description still distinguishes Basic and Premium features, so the North Star keeps Microsoft 365 Copilot (Premium) for the full license. (3) Learn states both that Cowork requires a Microsoft 365 Copilot license and that access is granted only through a spending policy; the effect of removing the license while a user is still in a policy that selects Cowork is not documented, so the guidance labels it "not documented" and treats both as required. (4) Section 02 said Microsoft Agent 365 "is licensed separately per user"; it is licensed per user, stand-alone or included with Microsoft 365 E7, and baseline registry features come with Microsoft 365 plans, so section 02 now says so and links to the purchasing page.
- **Consequences**: Funding guidance and limits use the three-tier order. Reclamation guidance warns that Cowork behavior after license removal must be confirmed.
- **Affects**: 02-target-architecture, 03-licensing-and-cost
- **Sources**: [S-064], [S-061], [S-070], [S-020], [S-045], [S-075], [S-069], [S-081]

## DR-050 – Risk tiers replace certification tiers

- **Status**: accepted
- **Date**: 2026-11-16
- **Context**: The certification tiers from DR-023 (personal, departmental, enterprise or high-impact) are scoped by audience only and cannot express data sensitivity, actions, external connectivity, or autonomy. Microsoft does not define a risk tiering for agents, plugins, or Cowork scenarios; it provides the controls that enforce a tier, such as availability by audience and publisher categories [S-082], [S-084], [S-126].
- **Options considered**: Keep certification tiers and add criteria; replace them with risk tiers classified by several criteria.
- **Decision**: Use three risk tiers, Low, Medium, and High, plus a Prohibited category. Requests are classified by audience, data sensitivity, write or action capability, external connectivity, and autonomy; the highest tier triggered by any criterion wins, and any Prohibited criterion makes the request Prohibited. Third-party and partner agents are never below Medium. The retired tiers map as personal to Low, departmental to Medium, and enterprise or high-impact to High. Risk tiers are a North Star design, not a Microsoft classification.
- **Consequences**: Section 04 is the single home for tier criteria and evidence; section 06 links to it. Supersedes DR-023.
- **Affects**: 04-governance-operating-model, 06-extensibility, 10-roadmap-maturity
- **Sources**: [S-001], [S-082], [S-084], [S-126]

## DR-051 – Business-unit governance lead role and Copilot center of excellence body

- **Status**: accepted
- **Date**: 2026-11-16
- **Context**: A hub-and-spoke operating model needs a named owner for business-unit intake and Low-tier approvals and a named central body for platform decisions. The canonical roles had no business-unit role, and "center of excellence" was used both as a team and as a role.
- **Options considered**: Reuse the adoption champion or business owner role; add a new canonical role and define the center of excellence as a body.
- **Decision**: Add the canonical role "business-unit governance lead" (runs intake, first-line approval of Low-tier requests, and local reviews). Define the Copilot center of excellence as a governance body staffed by the platform owner, program lead, enterprise architect, and security and compliance reviewer; it is not a role and does not appear in role columns.
- **Consequences**: Every responsibility table keeps exactly one accountable role per activity. Small organizations can assign the business-unit governance lead to an existing role holder.
- **Affects**: 04-governance-operating-model, 12-appendix
- **Sources**: [S-001]

## DR-052 – North Star governance defaults

- **Status**: accepted
- **Date**: 2026-11-16
- **Context**: Governance processes need starting values. Microsoft provides the controls (registry, agent rules, availability, exception-relevant settings) but no recommended decision times, expiry periods, or recertification cadences [S-082].
- **Options considered**: No defaults; set North Star defaults that organizations can adjust.
- **Decision**: Decision times of 5, 10, and 20 business days for Low, Medium, and High; ownerless agents resolved within 30 days with the platform owner as temporary owner; exceptions of at most 90 days that lapse automatically; recertification every 12, 6, and 3 months for Low, Medium, and High; forum cadences of monthly plus ad hoc (AI council), every 2 weeks (design authority and publishing board), monthly (business-unit governance review), weekly in pilots and monthly in production (operations review), and quarterly (governance review). When separation of duties prevents the normal approver, the Copilot center of excellence or another business unit's governance lead approves. All values are labeled "North Star default, adjustable" and are not Microsoft guidance.
- **Consequences**: Governance KPIs and stage gate evidence measure against these values. Organizations can change them without changing the process.
- **Affects**: 04-governance-operating-model, 09-measurement-kpis, 10-roadmap-maturity
- **Sources**: [S-001], [S-082]

## DR-053 – Copilot controls mapping

- **Status**: accepted
- **Date**: 2026-11-16
- **Context**: Microsoft's framework for governing Copilot and agents is now named "Copilot controls" (formerly Copilot Control System), with three pillars: Security and governance, Management controls, and Measurement and reporting [S-085]. Its overview lists Copilot Studio agents and does not name Copilot Cowork or Microsoft Agent 365 (verified 2026-11-16).
- **Options considered**: Structure section 04 by the three pillars; keep the North Star structure and map the pillars to it.
- **Decision**: Keep the North Star operating model structure and add one compact mapping table "Microsoft pillar | Capability areas | North Star page" to the section overview. Use the current name with the former name in parentheses. Copilot Studio controls in the framework are excluded under DR-003; Cowork and Agent 365 controls are mapped by the North Star, not by the framework.
- **Consequences**: Readers who know the Microsoft framework can find the matching North Star page. The mapping is revalidated with the framework page.
- **Affects**: 04-governance-operating-model, 12-appendix
- **Sources**: [S-085], [S-081]

## DR-054 – Aspirational word limit with recorded justification

- **Status**: accepted
- **Date**: 2026-11-16
- **Context**: The governance pages carry decision tables (responsibility allocation, tier criteria, lifecycle gates) whose text counts toward the 400–900 word target. Splitting them across more pages would hurt readability.
- **Options considered**: Enforce 900 words strictly; allow longer pages only with a recorded reason.
- **Decision**: Treat 900 words as aspirational. A page may exceed it only with a one-sentence `length-justification` in its front matter stating the added value; the validator reports such pages as accepted notes and warns when a long page has no justification or a short page has an unnecessary one.
- **Consequences**: Length exceptions are visible in every validation run and reviewable in pull requests.
- **Affects**: 04-governance-operating-model, 12-appendix
- **Sources**: [S-001]

## DR-055 – Governance content placement in placeholder sections

- **Status**: accepted
- **Date**: 2026-11-16
- **Context**: Sections 05 to 11 remain placeholders for later specifications. The governance guidance resolves deferred topics owned by sections 01 and 06 and needs governance KPIs and stage gate evidence without restructuring sections 09 and 10.
- **Options considered**: Add new KPI ids, columns, and subsections; make minimal edits and keep the detail in section 04.
- **Decision**: Section 01 replaces its scope rules and risk appetite deferred entries with pointers to the policy framework page; section 06 replaces its certification tier detail with a short risk tiers subsection that links to section 04; section 09 extends the existing GOV-L and GOV-O definitions; section 10 appends a short "Governance evidence:" clause to each stage's exit criteria and renames "Certification tiers" to "Risk tiers". No new KPI ids or table columns.
- **Consequences**: Placeholder sections keep their structure. Governance detail is maintained in section 04.
- **Affects**: 01-vision-and-scope, 06-extensibility, 09-measurement-kpis, 10-roadmap-maturity
- **Sources**: [S-001]

## DR-056 – Governance facts revalidated for the governance operating model

- **Status**: accepted
- **Date**: 2026-11-16
- **Context**: Rewriting section 04 re-verified the foundation statements and the planning research against Microsoft Learn. Several points differ from what was written earlier or from the research notes.
- **Options considered**: Keep the earlier wording; update the guidance to current Learn statements and record the differences.
- **Decision**: (1) Cowork access is granted only through spending policies; the Cowork entry under Agents > All Agents no longer controls access [S-006], [S-045]. (2) The availability source planned for agent audiences described Copilot Studio agents, so the North Star cites the general agents admin guide instead (Just me, Entire organization, Specific users/groups) [S-090]. (3) Model templates for Cowork are documented on spending policies [S-063], although the planning research found no mention on the Cowork pages. (4) The Cowork plugin page refers to a "Copilot administrator" role that the Entra built-in roles reference does not define [S-126], [S-095]; the guidance names AI Administrator and Global Administrator. (5) The responsibility table, policy layers, and separation of duties moved from the section overview to subpages; the overview no longer restates them. (6) Microsoft's framework is now named Copilot controls [S-085].
- **Consequences**: Section 04 pages cite the current sources; revalidation covers these items in the governance block of the revalidation checklist.
- **Affects**: 04-governance-operating-model, 12-appendix
- **Sources**: [S-006], [S-045], [S-063], [S-085], [S-090], [S-095], [S-126]

## DR-057 – E5 security baseline with E3 fallbacks

- **Status**: accepted
- **Date**: 2026-11-18
- **Context**: Several AI-specific security controls need Microsoft 365 E5. Microsoft's own Copilot controls split controls into Foundational (E3) and Optimized (E5) [S-102]. The Purview service description lists DLP that restricts Copilot from processing files and emails, Audit (Premium), Premium search, Communication Compliance prompt analysis, and Insider Risk Management as E5 capabilities [S-236].
- **Options considered**: E3 baseline with E5 add-ons; E5 baseline with E3 fallbacks; no license assumption; E7 baseline.
- **Decision**: The security control baseline assumes Microsoft 365 E5 plus Microsoft 365 Copilot (Premium). Every control that needs E5 or an extra license (Microsoft Agent 365, Microsoft Entra ID Governance, Microsoft Sentinel) is labeled and paired with an E3 fallback or a manual compensating control. The section overview lists the required baseline licenses and links to section 03.
- **Consequences**: E3 organizations get an explicit fallback for each gap; licensing detail stays in section 03.
- **Affects**: 05-security-compliance-responsible-ai, 03-licensing-and-cost
- **Sources**: [S-102], [S-236]

## DR-058 – North Star security defaults

- **Status**: accepted
- **Date**: 2026-11-18
- **Context**: Security processes need measurable starting values. Microsoft documents the controls but no organization-level targets.
- **Options considered**: No defaults; North Star defaults that organizations can adjust.
- **Decision**: All labeled "North Star default, adjustable": (1) incident targets: Critical triage 1 hour and containment 4 hours; High triage 4 hours and containment 24 hours; Medium and Low triage 1 business day, handled in the next operations review (weekly in pilots, monthly in production, per section 04); root cause review within 10 business days for Critical and High; (2) device access: multifactor authentication plus a managed or compliant device for Microsoft 365 Copilot and Copilot Cowork, no unmanaged access; (3) oversharing wave closure: all high-risk findings fixed or under a temporary control recorded as an exception of at most 90 days, medium and low findings with owner and due date, site owner access reviews complete; (4) labeling baseline: default label, auto-labeling of sensitive information types (E5), encryption on the highest labels, mandatory labeling for regulated business units; (5) responsible AI assessment depth: Low self-check, Medium short form reviewed by the platform owner, High full assessment reviewed by the security and compliance reviewer before the AI council decides.
- **Consequences**: Security KPIs and stage gate evidence measure against these values.
- **Affects**: 05-security-compliance-responsible-ai, 09-measurement-kpis, 10-roadmap-maturity
- **Sources**: [S-001]

## DR-059 – Cowork action approvals without a tiered pre-authorization rule

- **Status**: accepted
- **Date**: 2026-11-18
- **Context**: A tiered rule for letting users pre-authorize Cowork actions was proposed during clarification. Cowork asks for explicit approval of sensitive actions, and "Don't ask again" applies only to the current conversation; no admin setting controls this [S-119].
- **Options considered**: Tiered rule enforced by policy and audit sampling; no tiered rule, rely on enforceable controls.
- **Decision**: No tiered pre-authorization rule. The guidance states the documented built-in approval behavior; High-tier scenarios rely on enforceable controls (DLP, access scoped through the spending policy and audience, blocking plugins and MCP tools, audit review), and acceptable use guidance asks users not to skip approvals for external sends or shared-system changes.
- **Consequences**: No unenforceable rule; High-tier protection comes from controls the organization configures.
- **Affects**: 05-security-compliance-responsible-ai
- **Sources**: [S-119]

## DR-060 – Optional data-handling settings on by default

- **Status**: accepted
- **Date**: 2026-11-18
- **Context**: Web search grounding, Anthropic models, and Cowork browsing change where data is processed. This record originally cited Cowork browsing as off by default. As of 2026-12-15, Microsoft documents that default for GCC and does not state a worldwide tenant default [S-115], [S-657]. Anthropic models are off by default in the EU, EFTA, and UK and are outside the EU Data Boundary until they join starting December 2026; the DPA and EU Data Boundary do not apply to generated web search queries. Copilot residency commitments are documented separately [S-105].
- **Options considered**: Off by default; on with controls; no default.
- **Decision**: The North Star default, adjustable, keeps all three on with documented controls. Turning a setting off, including for regulated business units, needs a specific documented reason (regulatory, contractual, or data residency obligation, or a verified risk) approved by the AI council; preference is not a reason. The EU Data Boundary status of Anthropic models and of web search queries are examples of documented reasons for EU or regulated tenants. Where Microsoft's default differs, the guidance says so.
- **Consequences**: Capability is kept by default; every deviation is recorded with a reason.
- **Affects**: 05-security-compliance-responsible-ai
- **Sources**: [S-006], [S-105], [S-115], [S-657]
- **Amended by**: DR-134 (2026-11-26)

## DR-061 – Conditional Access targets the Office 365 app group

- **Status**: accepted
- **Date**: 2026-11-18
- **Context**: Microsoft's Copilot-specific Conditional Access page was removed. The Conditional Access reference lists Enterprise Copilot Platform and Copilot Data Platform inside the Office 365 app group, and the list is subject to change [S-113]. Targeting Copilot Cowork as a separate resource is not documented. Conditional Access remains the policy engine [S-108].
- **Options considered**: Target individual Copilot apps; target the Office 365 app group.
- **Decision**: The default policy (multifactor authentication plus a compliant device) targets the Office 365 app group, tested in report-only mode first. The guidance states that a Cowork-specific target is not documented.
- **Consequences**: Copilot and Cowork are covered together with the rest of Microsoft 365; revalidate the app group contents.
- **Affects**: 05-security-compliance-responsible-ai
- **Sources**: [S-113], [S-108]

## DR-062 – DSPM custom data risk assessments are not preview; wave closure aligned

- **Status**: accepted
- **Date**: 2026-11-18
- **Context**: Section 04 described custom data risk assessments as preview and said open findings block a wave. The current DSPM page does not label custom assessments as preview [S-106], [S-112]. Section 05 now defines the wave closure criterion.
- **Options considered**: Keep the earlier wording; correct it.
- **Decision**: Remove the preview label for custom assessments. Section 04 blocks a wave only on open high-risk findings without an exception and links to the closure criterion in section 05.
- **Consequences**: Sections 04 and 05 state one rule.
- **Affects**: 04-governance-operating-model, 05-security-compliance-responsible-ai
- **Sources**: [S-106], [S-112]

## DR-063 – Source id overflow for section 05

- **Status**: accepted
- **Date**: 2026-11-18
- **Context**: The section 05 source id block (S-100 to S-120) has too few free ids for the security guidance.
- **Options considered**: Renumber sources; continue in a new block.
- **Decision**: Section 05 uses S-102 and S-111 to S-120, then continues at S-225 after the last used id.
- **Consequences**: Existing ids stay stable.
- **Affects**: 12-appendix
- **Sources**: [S-001]

## DR-064 – Security content placement in placeholder sections

- **Status**: accepted
- **Date**: 2026-11-18
- **Context**: Sections 06 to 11 remain placeholders. The security guidance needs KPIs, gate evidence, decision rights, and resolved deferred entries without restructuring other sections.
- **Options considered**: New KPI ids, columns, and pages; minimal edits.
- **Decision**: Extend SEC-L and SEC-O in section 09; append a "Security evidence:" clause per stage in section 10 (about 3–12 words; the page may exceed 900 words with a justification); add an "AI incident response" row to the section 04 responsibility table; re-point deferred entries in sections 03, 04, and 08. In the section 10 stage table, the labeling baseline and DLP move to the controlled pilot mandatory controls and production adds Conditional Access for all users, matching the control baseline; incident targets for Medium and Low use the next operations review (weekly in pilots, monthly in production) as defined in section 04.
- **Consequences**: Placeholder sections keep their structure; security detail is maintained in section 05.
- **Affects**: 03-licensing-and-cost, 04-governance-operating-model, 08-integration-workflows, 09-measurement-kpis, 10-roadmap-maturity
- **Sources**: [S-001]

## DR-065 – Plugin terminology and the Plugins page

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: Microsoft Learn now describes a plugin as an installable package that adds capabilities, states that a single packaged skill is also a plugin and that agents are a type of plugin, and renames the user-facing Agent Store to the Plugins page. API and MCP plugins are agent actions of declarative agents. One Cowork page names "Plugin Builder (formerly Agent Builder)".
- **Options considered**: Keep the foundation wording; adopt the Learn terminology.
- **Decision**: Adopt the Learn terms in the glossary and section 06 (plugin, Plugins page, agent action). Keep "Agent Builder" as the tool name and note the "Plugin Builder" variant until Learn is consistent (verified 2026-11-19).
- **Consequences**: The glossary entry for plugin is updated and new entries are added; the naming variant is a revalidation item.
- **Affects**: 06-extensibility, 12-appendix
- **Sources**: [S-042], [S-254], [S-267]

## DR-066 – Work IQ Dev Tools as the default pro-code tooling

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: Learn names Work IQ Dev Tools (`wiqd` CLI) the default professional-developer path for plugins and declarative agents. Its status conflicts: "generally available" on the plugin prerequisites and MCP and API plugins pages, "preview" on the Cowork development page, and "preview … experimental, prerelease" on the federated connectors overview (re-verified 2026-11-19).
- **Options considered**: Microsoft 365 Agents Toolkit as the default; Work IQ Dev Tools as the default.
- **Decision**: Recommend Work IQ Dev Tools for plugins and declarative agents; keep Microsoft 365 Agents Toolkit for existing projects and custom-engine agents. State the status conflict with the date. High-tier releases follow the section 04 preview rule: a generally available or manual control (validation on upload and manual review of the approval record) accompanies any preview tool.
- **Consequences**: Section 06 pins tool and schema versions; the status is a revalidation item.
- **Affects**: 06-extensibility, 08-integration-workflows
- **Sources**: [S-129], [S-267], [S-125], [S-164]

## DR-067 – North Star extensibility defaults

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: Section 06 needs defaults for who builds what, where MCP servers run, which extensions use a pipeline, how much adversarial testing each tier gets, the minimum tier of custom-engine agents, and how much notice users get before retirement. Learn does not prescribe these.
- **Options considered**: Leave each decision to the organization; set adjustable defaults.
- **Decision**: Adopt these defaults, labeled "North Star default, adjustable": maker personas (business makers build skills and no-code agents at Low and Medium; a plugin package with only skills counts as a skill; pro developers build plugins, declarative agents, connectors, and MCP integrations; the platform team builds custom-engine agents, shared connectors and MCP servers, and templates; High tier is built or reviewed by pro developers or the platform team); MCP hosting (organization-hosted at any tier, vendor-hosted only after the vendor review and never below Medium, no maker or ad hoc hosting); pipeline required for Medium and High extensions published to the organization, with a platform team shared pipeline for business makers; red-team depth (Low self-check, Medium threat-model review, High red-team before release and at each recertification); custom-engine agents never below Medium; 30 days' notice before retirement or a breaking major version, immediate removal for security incidents.
- **Consequences**: Each default has one home page in section 06; other pages link to it.
- **Affects**: 06-extensibility
- **Sources**: [S-134], [S-137]

## DR-068 – Catalog: Microsoft Agent 365 registries plus a governance record

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: The Agent registry documents owner and version; the Tools registry (plugins, skills, MCP servers) documents only Name, Status, Type, and Publisher. Risk tier, recertification date, support contact, and reuse count are not documented in either.
- **Options considered**: A separate catalog system; registries only; registries plus a governance record.
- **Decision**: For extensions published to the organization, the registries are the system of record. A lightweight governance record per extension holds the owner of Tools registry entries, risk tier, recertification date, support contact, reuse count, and catalog status, and links to the registry entry and to the source repository, where the package manifest holds the version.
- **Consequences**: No extra system is introduced; the record schema lives in section 06.
- **Affects**: 06-extensibility, 09-measurement-kpis
- **Sources**: [S-255], [S-082]

## DR-069 – Publishing to the organization is the only controlled path

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: Sharing a Cowork plugin with specific people needs no admin approval, and no single tenant setting turns plugin sharing off. Users can also keep personal skills and share Agent Builder agents with specific people. A shared plugin can only do what the underlying Microsoft 365 controls allow and grants no extra access.
- **Options considered**: Require registration of every shared extension (not enforceable); set a size threshold (not enforceable); treat personal and user-shared extensions as user-managed.
- **Decision**: Personal skills and plugins or Agent Builder agents shared with specific people are user-managed extensions outside the catalog and pipeline. Controls apply after sharing: block publishers, plugins, or MCP servers in Agents > Tools; DLP; audit of plugin activity (a share event itself is not documented); monthly review of shared items, including "Shared by creator" agents. Acceptable-use guidance asks users to publish to the organization instead of sharing widely. This is recorded as a known product gap with compensating controls: owner platform owner, revalidated at every review, and re-decided when Microsoft adds a sharing control. Medium tiering of skills-only plugins follows the section 04 criteria.
- **Consequences**: Section 04 lifecycle stages apply to extensions published to the organization; the gap is a revalidation item.
- **Affects**: 04-governance-operating-model, 06-extensibility
- **Sources**: [S-126], [S-084]

## DR-070 – Licensing of catalog and tool controls

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: The Agent 365 service description splits the controls section 06 uses. Agent Registry inventory and basic governance actions (publish, deploy, block, delete, approve, assign, reassign owner) are included with Microsoft 365 plans. Policy templates, tenant-wide control of which tools and MCP servers agents can access, Purview DLP that blocks agents from sensitive content, and Defender blocking of tool invocations need Agent 365 or Microsoft 365 E7.
- **Options considered**: State licensing once in section 03; label each control where it is used.
- **Decision**: Label each catalog, governance, and tool control in section 06 with its license, consistent with DR-013. Agent 365 stays a required North Star component, so no separate fallback is written. Some items are not available in GCC.
- **Consequences**: Section 06 links section 03 for prices and plans.
- **Affects**: 06-extensibility
- **Sources**: [S-081]

## DR-071 – Org-wide sharing of Agent Builder agents limited to trained business makers

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: Agents > Settings > Sharing controls who can share Agent Builder agents with the whole organization; Microsoft's default is All users. Disabling org-wide sharing does not prevent direct sharing with specific people (verified 2026-11-19).
- **Options considered**: Keep All users; limit to trained makers; turn sharing off until a later stage.
- **Decision**: Set org-wide sharing to Specific users or groups (business makers who completed maker training) and expand to All users at the Scale stage (North Star default, adjustable). Agent Builder agents shared with specific people are user-managed extensions (DR-069).
- **Consequences**: Section 10 Scale evidence includes "Agent Builder sharing widened".
- **Affects**: 06-extensibility, 10-roadmap-maturity
- **Sources**: [S-084], [S-265]

## DR-072 – Federated Copilot connectors can expose write tools

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: The federated connectors overview documents write, update, and delete tools that default to "Needs approval"; custom federated connectors are set up by a Global Administrator or AI Administrator. The Copilot connectors overview still states that federated connectors are read-only, and the federated connectors overview says they remain read-only in one experience.
- **Options considered**: Treat federated connectors as read-only; follow the setup page.
- **Decision**: Follow the federated connectors overview: federated connectors can expose write tools that default to "Needs approval". State the divergence with the date and treat write-capable connectors as write actions for tiering.
- **Consequences**: The overview wording is a revalidation item.
- **Affects**: 06-extensibility, 08-integration-workflows
- **Sources**: [S-163], [S-164], [S-260]

## DR-073 – Source id overflow for section 06

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: The section 06 source id block has six free ids (S-129, S-134, S-135, S-137, S-138, S-139) for 26 new sources.
- **Options considered**: Renumber sources; continue in the overflow block.
- **Decision**: Use the free section 06 ids first, then continue at S-250 after the last used id.
- **Consequences**: Existing ids stay stable.
- **Affects**: 12-appendix
- **Sources**: [S-001]

## DR-074 – Extensibility content placement and diagram replacement

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: Sections 07 to 11 remain placeholders. The extensibility guidance needs KPIs, gate evidence, and resolved deferred entries without restructuring other sections. The foundation diagrams D-06-01 to D-06-03 do not cover the new pages.
- **Options considered**: New KPI ids and columns; minimal edits.
- **Decision**: Extend REU-L and REU-O in section 09; append an "Extensibility evidence:" clause per stage in section 10; re-point deferred entries in sections 05 and 08. Replace D-06-01 to D-06-03 with D-06-01 to D-06-18 and delete `extension-landscape.drawio.svg`; the D-06-03 reference in DR-019 is historical.
- **Consequences**: Placeholder sections keep their structure; extensibility detail is maintained in section 06.
- **Affects**: 05-security-compliance-responsible-ai, 06-extensibility, 08-integration-workflows, 09-measurement-kpis, 10-roadmap-maturity
- **Sources**: [S-001]

## DR-075 – Agents usage report verified (supersedes DR-036)

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: DR-036 recorded that the agents usage report was only announced in the release notes and that its availability was not verified. Microsoft Learn now documents the Agents usage report (preview) in the Microsoft 365 admin center.
- **Options considered**: Keep citing the release notes; cite the report page.
- **Decision**: REU-O in section 09 cites the report page with the status preview (verified 2026-11-19) instead of the release notes. The release notes stay cited in section 11.
- **Consequences**: DR-036 is superseded; the preview status is a revalidation item.
- **Affects**: 06-extensibility, 09-measurement-kpis
- **Sources**: [S-256]

## DR-076 – North Star adoption defaults

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: Microsoft's adoption guidance gives no program scope, wave sizes, champion ratio, support targets, or re-enablement steps. Section 07 needs adjustable defaults so a program can start without inventing them.
- **Options considered**: Microsoft guidance only, without values; labeled North Star defaults.
- **Decision**: Adopt these defaults, each labeled "North Star default, adjustable" on one home page in section 07: program scope (Copilot Chat light track for all employees from the Controlled pilot stage once Conditional Access covers all employees, otherwise from Production; full wave program for Premium and Cowork users); waves (pilot 6–8 weeks with 50–300 users; standard waves of about 500–2,000 users over 8 weeks; the organization-wide launch is the final wave for the remaining Premium and Cowork users once the pilot and at least one standard wave have closed and the kit is stable); a 45-minute manager briefing with at least 80% of people managers briefed; a 30-minute Cowork module before Cowork access; Premium onboarding within two weeks; Copilot Academy available to all users; about one champion per 50 users with protected time and non-monetary recognition; support targets of 1, 2, and 5 business days with immediate incident routing; a re-enablement offer by custom organizational message to inactive Copilot users; a monthly, quarterly, and wave-close progress-reporting rhythm; organizational message roles (program lead as Writer, platform owner as Approver, cost owner signs off notices).
- **Consequences**: Organizations adjust values on the home page and record material changes here. None of these values is Microsoft guidance.
- **Affects**: 07-adoption-change
- **Sources**: [S-001], [S-291]

## DR-077 – Phase model for adoption waves

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: Microsoft's pages use different phase models: the User Enablement Guide has four phases, the leaders page four differently named phases, and the IT admin guide five steps (verified 2026-11-19). The Microsoft Adoption hub links the kits that use these models.
- **Options considered**: Pick one Microsoft model; invent a North Star model; map the Microsoft models onto the wave.
- **Decision**: Every wave uses the four User Enablement Guide phases (prepare = Get ready; launch = Onboard & engage; support = Deliver impact; review = Extend & optimize). The IT admin guide's five steps serve as the technical readiness checklist. Section 07 states the conflict with its verification date.
- **Consequences**: Readers can map Microsoft material to each wave; the phase names are a revalidation item.
- **Affects**: 07-adoption-change
- **Sources**: [S-151], [S-288], [S-145], [S-149]

## DR-078 – Champion ratio is a North Star design

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: Microsoft's champion guidance documents no champion ratio or time commitment; champion duties sit alongside the core job (verified 2026-11-19).
- **Options considered**: No ratio; third-party ratio figures; a North Star default.
- **Decision**: Use about one champion per 50 users, at least one per team or site, with 2 hours a week during a wave's first 3 months and 2 hours a month afterwards. A champion counts as inactive after two months without activity, and the business-unit governance lead names a replacement within one month. Do not cite third-party ratio figures.
- **Consequences**: The ratio is labeled as a North Star default and revalidated if Microsoft publishes guidance.
- **Affects**: 07-adoption-change
- **Sources**: [S-151], [S-152]

## DR-079 – In-product feedback deviates from Microsoft's recommendation

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: Microsoft recommends enabling feedback and log files and content samples, which may include Copilot prompts and responses; policies left Not Configured behave as Enabled.
- **Options considered**: Follow Microsoft's recommendation; turn all feedback off; keep feedback on without content.
- **Decision**: Keep feedback and in-product surveys on; turn screenshots and attachments, log files and content samples, and Microsoft follow-up off; leave feedback portal access at Microsoft's default. A regulated business unit may turn feedback and surveys off with a documented reason. The defaults live as one row in the section 05 control baseline default settings table; section 07 explains the feedback loop.
- **Consequences**: Microsoft receives less diagnostic detail; internal channels (champions, surveys, service desk) capture it instead.
- **Affects**: 05-security-compliance-responsible-ai, 07-adoption-change
- **Sources**: [S-162]

## DR-080 – Reporting privacy and report name concealment

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: Adoption reporting can expose individuals. The Copilot Dashboard minimum group size defaults to 10 (at least 5) while another Viva Insights page cites five; admin center reports conceal user, group, and site names by default, and showing identifiable data is audited. The section 03 license review needs per-user last-activity data.
- **Options considered**: Identifiable reports for everyone with report access; concealment on permanently; concealment on unless a privacy assessment approves identifiable reports.
- **Decision**: Report adoption at group level only, with a minimum group size of Microsoft's threshold or at least 10. Keep "Conceal user, group, and site names in all reports" on unless a privacy assessment (and works council consultation where required) approves identifiable reports for the section 03 license review; if approved, give user-detail report roles only to the cost owner and platform owner and Usage Summary Reports Reader (with no user details) to other viewers. Without approval, the group-level fallback applies: the 30-day organizational message still reaches inactive users without names, champions run open sessions for low-usage groups, no manager notice is sent, and license decisions are made per licensing group under the section 03 rule.
- **Consequences**: Per-user reclamation runs only after a documented privacy approval.
- **Affects**: 03-licensing-and-cost, 07-adoption-change
- **Sources**: [S-154], [S-155], [S-159], [S-291]

## DR-081 – Frontier subset of champions

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: New features need a small, trained audience to try them before broad release. Frontier enrollment covers specific users or groups and needs no Copilot license; Frontier agents published from 2026-03-29 are available only to Frontier-enrolled users.
- **Options considered**: Enroll all users; enroll only the platform team; a named subset of champions plus the platform team.
- **Decision**: About 10% of champions plus the platform team are enrolled in Frontier and form the default named audience of the section 11 Pilot step; everyone else stays on Standard release.
- **Consequences**: Champions prepare scenarios and messages before features reach their teams; section 07 is the single home of the subset.
- **Affects**: 07-adoption-change, 11-continuous-evaluation
- **Sources**: [S-223]

## DR-082 – Naming in adoption guidance

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: Microsoft Learn adoption pages name the app "Microsoft Copilot", while the Copilot Success Kit and Cowork pages say "Microsoft 365 Copilot".
- **Options considered**: Follow Learn; keep the canonical name.
- **Decision**: Keep "Microsoft 365 Copilot" as the canonical name (DR-025) and note Learn's "Microsoft Copilot" once on the section 07 overview.
- **Consequences**: Product names stay consistent across sections; the naming is a revalidation item.
- **Affects**: 07-adoption-change
- **Sources**: [S-147]

## DR-083 – Source id overflow for section 07

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: The section 07 source id block (S-145 to S-162) has too few free ids for the adoption sources.
- **Options considered**: Renumber sources; continue in the overflow block.
- **Decision**: Use S-145 to S-159, S-161, and S-162 in the section 07 block, then S-279 onward after S-278.
- **Consequences**: Existing ids stay stable.
- **Affects**: 12-appendix
- **Sources**: [S-001]

## DR-084 – Adoption content placement and diagram replacement

- **Status**: accepted
- **Date**: 2026-11-19
- **Context**: Sections 08 to 11 remain placeholders. The adoption guidance needs KPI extensions, stage evidence, resolved deferred entries, and a few single-home additions in other sections without restructuring them. The foundation diagrams D-07-01 and D-07-02 do not cover the new pages.
- **Options considered**: New KPI ids and columns; minimal edits.
- **Decision**: Extend ADO-L, ADO-O, VAL-L, and VAL-O in section 09; append an "Adoption evidence:" clause per stage in section 10; re-point deferred entries in sections 03, 06, 10, and 11; add the in-product feedback row to the section 05 settings table, the Frontier subset as the default audience in the section 11 Pilot row, and the report name concealment note with the group-level license rule in section 03. Replace D-07-01 and D-07-02 with D-07-01 to D-07-18 and delete `adoption-enablers.drawio.svg`.
- **Consequences**: Placeholder sections keep their structure; adoption detail is maintained in section 07.
- **Affects**: 03-licensing-and-cost, 05-security-compliance-responsible-ai, 06-extensibility, 07-adoption-change, 09-measurement-kpis, 10-roadmap-maturity, 11-continuous-evaluation
- **Sources**: [S-001]

## DR-085 – Integration pattern catalog and reuse before build

- **Status**: accepted
- **Date**: 2026-11-20
- **Context**: Section 08 had a five-row foundation pattern table and no rule for choosing between Microsoft-built connectors, vendor services, and custom builds, or for sources whose permissions can't be mapped.
- **Options considered**: Free choice per project; build first; reuse before build with a permission rule.
- **Decision**: Define ten integration patterns, including Microsoft 365 grounding in other apps and multi-agent hand-offs. Apply the North Star preference order (default, adjustable): built-in Microsoft 365 capability, Microsoft-built Copilot connector, vendor-hosted MCP server or vendor connector after the section 06 vendor review, then a custom integration component. Synced connectors index with permissions mapped from the source; content whose permissions can't be mapped is indexed for everyone only with the content owner's confirmation and without High-sensitivity data, otherwise live fetch or out of scope. Diagrams D-08-03 to D-08-06 show the patterns and reference designs.
- **Consequences**: Custom builds need a documented reason; oversharing through connectors is prevented at design time.
- **Affects**: 06-extensibility, 08-integration-workflows
- **Sources**: [S-163], [S-164]

## DR-086 – Platform foundation defaults

- **Status**: accepted
- **Date**: 2026-11-20
- **Context**: Integrations depend on test environments, residency, network, and identity configuration that earlier sections deferred to section 08.
- **Options considered**: Dedicated test tenant always; scoped test audience; Multi-Geo always; organization's choice for residency and network.
- **Decision**: North Star defaults, adjustable: test with a scoped test audience in production using nonproduction data, with a dedicated test tenant only when justified and recorded. Multinational organizations use Microsoft 365 Multi-Geo, except where the organization relies on the EU Data Boundary: Multi-Geo customers are not in scope for the EU Data Boundary, so Multi-Geo then needs the security and compliance reviewer's acceptance, recorded as a decision (decided 2026-11-20). The Multi-Geo license facts get a short subsection on the section 03 purchasing page. TLS inspection and proxy authentication are bypassed for the Microsoft 365 endpoints Copilot and Cowork use. Tenant restrictions are the organization's choice between universal tenant restrictions v2 through Global Secure Access and proxy header injection.
- **Consequences**: Residency trade-offs are explicit; the only documented TLS exception is decryption of sign-in domains for proxy-based tenant restrictions.
- **Affects**: 03-licensing-and-cost, 05-security-compliance-responsible-ai, 08-integration-workflows
- **Sources**: [S-318]

## DR-087 – Hosting model for custom integration components

- **Status**: accepted
- **Date**: 2026-11-20
- **Context**: Section 06 deferred the hosting architecture for MCP servers and custom-engine agents; business units also host their own components.
- **Options considered**: One mandatory central platform; free hosting per business unit; shared platform with conditional business-unit hosting.
- **Decision**: North Star default, adjustable: a shared hosting platform operated by the platform team with a central API gateway. Business units may host custom integration components that follow the reference architecture, publish through the gateway, meet tier service levels, and have an integration record; other hosting needs a section 04 exception. The gateway also fronts custom-engine agent messaging endpoints where the channel allows; Foundry-published agents use Foundry's managed channel with tool calls through the gateway. Vendor-hosted MCP servers connect directly. On-premises systems are never exposed directly; live access goes through a custom integration component over VPN or ExpressRoute. Components are hosted in the geography of the data they process. Azure services are the organization's choice.
- **Consequences**: One governed entry point for custom integration components; vendor services are governed by vendor review and tool controls instead. Behind the gateway, a custom-engine agent still validates the Azure Bot Service token itself [S-393] (verified 2026-11-23).
- **Affects**: 06-extensibility, 08-integration-workflows
- **Sources**: [S-350], [S-393]

## DR-088 – Operating defaults for custom integration components

- **Status**: accepted
- **Date**: 2026-11-20
- **Context**: Custom integration components need service levels, resilience, logging, and ownership rules.
- **Options considered**: No targets; uniform targets; targets by risk tier.
- **Decision**: North Star defaults, adjustable: service levels by risk tier (Low best effort; Medium 99.5% monthly, recovery within 1 business day; High 99.9% monthly, recovery within 4 hours). Zone redundancy for every tier; a second region in the same geography for High-tier components and components a business-critical process depends on, as classified by the organization's business impact analysis. Metadata-only logging, with content logging only temporarily, approved by the security and compliance reviewer, and kept 30 days. No response-time target beyond documented host limits.
- **Consequences**: Operating cost scales with risk; prompts and tool content are not retained by default.
- **Affects**: 08-integration-workflows, 09-measurement-kpis
- **Sources**: [S-001]

## DR-089 – One integration inventory

- **Status**: accepted
- **Date**: 2026-11-20
- **Context**: The section 06 catalog recorded only extensions published to the organization, so connectors, hosted components, and external consumers had no owner or recertification record.
- **Options considered**: Separate integration register; extend the section 06 catalog; no inventory.
- **Decision**: Extend the section 06 catalog to every integration through integration records: Microsoft-built connectors, vendor-hosted MCP servers and vendor connectors, custom integration components, and reverse-direction consumers (admin consent only after the record exists). Section 08 is the single home of the rule; the section 06 catalog page links to it.
- **Consequences**: Every integration has an owner, tier, service level, recertification date, vendor review, consented permissions, and billing link.
- **Affects**: 06-extensibility, 08-integration-workflows
- **Sources**: [S-001]

## DR-090 – AI prepares, the system approves

- **Status**: accepted
- **Date**: 2026-11-20
- **Context**: Cowork asks the user before changing shared systems, but consequential changes in systems of record often need a second person.
- **Options considered**: User approval for every change; a second approver inside the workflow; drafts or requests approved by the system of record.
- **Decision**: For consequential changes in a system of record, Copilot and Cowork create drafts or requests, and the system's existing approval and segregation-of-duties controls are never bypassed; the user's Cowork approval covers only non-consequential changes. The workflow design template is mandatory before go-live for High-tier workflows. Section 08 is the single home; the section 04 autonomy policy links to it.
- **Consequences**: Existing control frameworks and audit evidence stay intact.
- **Affects**: 04-governance-operating-model, 08-integration-workflows
- **Sources**: [S-006]

## DR-091 – Reverse direction and multi-agent hand-offs

- **Status**: accepted
- **Date**: 2026-11-20
- **Context**: Organization apps and non-Microsoft AI tools can use Microsoft 365 data through the Work IQ API or the Copilot Retrieval API; connected agents and the Work IQ agent-to-agent endpoint are documented without a preview label.
- **Options considered**: Out of scope; organization apps only; a governed pattern. For hand-offs: preview-only; documented hand-offs allowed under normal tiers.
- **Decision**: Include Microsoft 365 grounding in other apps as a pattern with delegated identity; non-Microsoft AI tools need a vendor review and are never below Medium tier. Allow multi-agent hand-offs in production where Microsoft documents them, under the normal section 04 tiers; undocumented or preview hand-offs go to section 11 first. This supersedes the earlier preview-only clarification (decided 2026-11-20).
- **Consequences**: Data leaving the Microsoft 365 boundary is governed; documented capabilities aren't blocked.
- **Affects**: 08-integration-workflows, 11-continuous-evaluation
- **Sources**: [S-334], [S-338], [S-340], [S-346]

## DR-092 – ITSM automation defaults

- **Status**: accepted
- **Date**: 2026-11-20
- **Context**: Several sections deferred service desk automation, Message center intake, access requests, and containment playbooks to section 08.
- **Options considered**: Manual processes; full automation; automation with least privilege and severity limits.
- **Decision**: Daily Message center pull into the ITSM tool. Access and Premium license requests through Graph group membership after manager and, for licenses, cost owner approval. Credit requests redirected to the ITSM tool for the cost owner. Containment automatic only for Critical severity, using generally available and beta APIs labeled beta (decided 2026-11-20). Automation identities: each automation is a High-tier custom integration component (automation workflow) with a managed identity; group writes use a role scoped to an administrative unit; the containment identity is separate and alerted on use. The containment playbook keeps the High service level with a second region; request and intake automations record Medium. Verified 2026-11-23: service principals, including managed identities, can hold roles scoped to an administrative unit but use them only with Directory Readers at tenant scope [S-397]; managed identity support for Power Automate cloud flows calling Microsoft Graph is not documented, so Power Automate handles approvals only and Azure Logic Apps makes the Graph changes [S-398].
- **Consequences**: Faster, auditable operations without tenant-wide write permissions (tenant-wide read through Directory Readers remains); beta API use is labeled and revalidated.
- **Affects**: 03-licensing-and-cost, 04-governance-operating-model, 05-security-compliance-responsible-ai, 07-adoption-change, 08-integration-workflows, 11-continuous-evaluation
- **Sources**: [S-001], [S-397], [S-398]

## DR-093 – Integration content placement and diagram replacement

- **Status**: accepted
- **Date**: 2026-11-20
- **Context**: Sections 08 to 11 remain mostly placeholders. Integration guidance needs KPI extensions, stage evidence, resolved deferred entries, and a few pointers in other sections without restructuring them. The foundation diagrams D-08-01 and D-08-02 do not cover the new pages.
- **Options considered**: New KPI ids and columns; minimal edits.
- **Decision**: Extend REL-L, REL-O, and COS-O in section 09; append an "Integration evidence:" clause per stage in section 10; resolve or re-point deferred entries in sections 02 to 07 and 11, with model selection re-pointed to section 11; add pointer links from the section 06 catalog page and the section 04 autonomy policy; add a Microsoft 365 Multi-Geo add-on subsection on the section 03 purchasing page; add the glossary terms "integration" and "custom integration component". Replace D-08-01 and D-08-02 with D-08-01 to D-08-25 and delete `integration-landscape.drawio.svg`.
- **Consequences**: Placeholder sections keep their structure; integration detail is maintained in section 08.
- **Affects**: 02-target-architecture, 03-licensing-and-cost, 04-governance-operating-model, 05-security-compliance-responsible-ai, 06-extensibility, 07-adoption-change, 08-integration-workflows, 09-measurement-kpis, 10-roadmap-maturity, 11-continuous-evaluation, 12-appendix
- **Sources**: [S-001]

## DR-094 – Retrieval API status in section 03

- **Status**: accepted
- **Date**: 2026-11-20
- **Context**: Section 03 described the Copilot Retrieval API as preview. The Retrieval API overview documents a v1.0 API; only its pay-as-you-go billing is preview [S-340], [S-341].
- **Options considered**: Keep the preview label; qualify it as billing in preview.
- **Decision**: Section 03 now states that pay-as-you-go billing for the Retrieval API is in preview; the section 08 overview and integration patterns page state that the API itself is generally available.
- **Consequences**: Licensing pages stay correct without restructuring; the API status is maintained in section 08.
- **Affects**: 03-licensing-and-cost, 08-integration-workflows
- **Sources**: [S-340], [S-341]

## DR-095 – Conditional Access must permit the Cowork host app

- **Status**: accepted
- **Date**: 2026-11-23
- **Context**: DR-061 stated that a Cowork-specific Conditional Access target is not documented. The current Cowork network endpoints page names the Cowork host app as the token audience for Cowork requests and says Conditional Access policies must permit it [S-312]. Whether the host app belongs to the Office 365 app group is not documented.
- **Options considered**: Keep the Office 365 app group alone; add the Cowork host app to the Copilot policy.
- **Decision**: The default policy targets the Office 365 app group and the Cowork host app. Section 05 states the requirement; the section 08 identity runbook carries the reference policy. DR-061 otherwise stands.
- **Consequences**: Cowork sign-ins meet the same multifactor authentication and compliant device policy; revalidate the host app's relation to the Office 365 app group.
- **Affects**: 05-security-compliance-responsible-ai, 08-integration-workflows
- **Sources**: [S-312], [S-113]
- **Amended by**: DR-151 (2026-12-15)

## DR-096 – KPI catalog: measures, owners, and source of record

- **Status**: accepted
- **Date**: 2026-11-23
- **Context**: Sections 03 to 08 and 10 reference 16 KPI ids in eight dimensions, but the foundation catalog held one-line definitions without calculation, owner, or source of record. Microsoft reports define "active" and "task" differently, the Microsoft Copilot Dashboard has no Cowork metrics, and Microsoft records no completed task for Cowork [S-180], [S-184], [S-065].
- **Options considered**: New KPI ids for agents, support, and network readiness; measures inside the existing ids; one owner per KPI or per dimension; credits per completed task; credits per Cowork task or per session.
- **Decision**: Keep the 16 ids and add measures inside them, each with calculation, source of record, owner, cadence, and coverage gap. One owner per dimension: program lead for ADO and VAL; platform owner for QUA, REL, REU, and GOV; security and compliance reviewer for SEC; cost owner for COS. Source of record: admin center usage reports for tenant totals and license use, cost management for cost, the Microsoft Copilot Dashboard for adoption by group, and for Cowork the Cowork usage report for tenant totals and the Consumption Dashboard for groups (decided 2026-11-23). COS-O measures credits per Cowork task (cost management credits divided by Cowork report tasks over the same period, with tasks summed from the monthly Cowork CSV from Production) and credits per successful task in value studies; from Production it adds credits per Cowork session by group from the Viva Insights custom consumption query, the one named source-of-record exception (analysis decision 2026-11-23). SEC-L gains a control baseline readiness measure for the Foundation gate, and QUA-L counts Medium and High-tier extensions only (analysis decision 2026-11-23). Deferred measures sit in existing ids: support and training in ADO, network readiness in REL-L, integration service levels in REL-O, integration usage in ADO-L, workflow value in VAL-O. Change control: the program lead approves editorial changes; calculation, gate threshold, or gate hold rule changes need the AI council and a decision record. Corrects the earlier ADO-O gap "Starts 2026-04-01; no department view": the Cowork report's user table starts 2026-04-01 [S-180], and the Consumption Dashboard now has Organization and Job function filters [S-184].
- **Consequences**: KPI ids stay stable across sections; links that cite a definition point to the section 09 KPI catalog; Cowork task counts and completion stay owner-supplied where Microsoft offers no data. Implementation check (2026-11-24): Learn documents only a 28-day default for the Cowork usage report, so COS-O uses the report's rolling window with the same days of cost management daily usage until a calendar month is confirmed in the product; the Consumption Dashboard's average credits per Cowork task is context only [S-180], [S-420]. Cross-section alignment (2026-11-24): section 05 data protection now reads "Label coverage feeds SEC-L and DLP matches feed SEC-O", matching the catalog.
- **Affects**: 03-licensing-and-cost, 05-security-compliance-responsible-ai, 07-adoption-change, 08-integration-workflows, 09-measurement-kpis, 10-roadmap-maturity
- **Sources**: [S-180], [S-184], [S-065], [S-141], [S-420]

## DR-097 – Targets, thresholds, and status rule

- **Status**: accepted
- **Date**: 2026-11-23
- **Context**: Sections 09 and 10 deferred numeric thresholds per KPI and use-case tier, and the section 04 policy framework kept a budget variance placeholder. Microsoft publishes no targets for Copilot measures; its peer benchmarks need 50 or more licenses [S-141].
- **Options considered**: Microsoft benchmarks as targets; numeric defaults for every measure; numeric defaults for control and hygiene measures with baseline-relative targets for outcomes.
- **Decision**: Control and hygiene measures (security and compliance, governance, reliability, quality, and cost hygiene such as unassigned licenses and license utilization) get default numbers per maturity stage, with pass-or-fail values at Foundation; license utilization is cost hygiene with section 03 reclamation as the corrective action (analysis decision 2026-11-23). Outcome measures (adoption, value, reuse, unit cost) get baseline-relative targets that the business owner sets at stage entry. Risk-tier variants apply only to SEC, REL, and GOV. Status rule: on track, watch inside a tolerance band (default 10%, zero for pass-or-fail), act beyond it or after two watch readings, and no data with the owner's reason (two in a row count as act). A minimum KPI set per stage and a vanity rule (no usage measure without its outcome measure). Peer benchmarks are context only. All values are labeled "North Star default, adjustable".
- **Consequences**: Section 10 gates have numbers to test; the section 04 budget variance placeholder links the COS-O threshold.
- **Affects**: 04-governance-operating-model, 09-measurement-kpis, 10-roadmap-maturity
- **Sources**: [S-141]

## DR-098 – Value measurement method

- **Status**: accepted
- **Date**: 2026-11-23
- **Context**: Sections 07 and 08 deferred value baselines and reporting. Microsoft's method asks for a baseline in the system of record, a 90-day target, the same method after go-live, and separate measured and modeled values [S-460], [S-461]; the Viva Insights business impact report needs 65 Copilot and 65 non-Copilot users and doesn't test significance [S-416].
- **Options considered**: Plain before and after; randomized control groups; staggered waves; counting assisted hours as value.
- **Decision**: Baseline over the 4 weeks before go-live and outcome over weeks 9 to 12; staggered wave comparison, with plain before and after labeled directional; 30 or more people per group measured, 10 to 29 directional, under 10 not reported; the business impact report only at its 65 and 65 minimum and labeled directional (decided 2026-11-23); re-baselining after material change and at least every 12 months; four value signal classes, with Microsoft-estimated signals as context only; Microsoft's Copilot impact statements as the survey default; an optional value-to-cost calculation checked by the finance partner and the program lead. All values are labeled "North Star default, adjustable".
- **Consequences**: Section 07 wave planning links the comparison-wave constraint; value reports carry a measured or directional label.
- **Affects**: 07-adoption-change, 08-integration-workflows, 09-measurement-kpis
- **Sources**: [S-460], [S-461], [S-416]

## DR-099 – Reviews, corrective action, and the gate hold rule

- **Status**: accepted
- **Date**: 2026-11-23
- **Context**: Section 10 holds a gate on a "material KPI breach" without defining it, and readings had no path to decisions.
- **Options considered**: AI council discretion for every breach; automatic holds for every KPI; automatic holds only for control KPIs.
- **Decision**: Weekly operational reviews in the controlled pilot and wave support periods, monthly otherwise; a monthly program review; a quarterly steering review for gate decisions, mapped to the section 04 forums. A corrective action path per dimension names the decision owner and the action page in sections 03 to 08. A control KPI (security and compliance, reliability, governance) in act or without data holds the gate; release before recovery needs a time-limited section 04 exception approved by the security and compliance reviewer and the AI council; any other named KPI in act or without data goes to the AI council. The program lead produces the KPI extract for the section 10 evidence pack. All values are labeled "North Star default, adjustable".
- **Consequences**: This defines the section 10 material KPI breach; section 10 keeps the gate criteria and evidence pack templates. Cross-section alignment (2026-11-24): the section 04 operations review in decision rights and forums and monitoring and improvement now runs weekly in pilots and wave support periods, monthly otherwise, replacing "weekly in pilots, monthly in production".
- **Affects**: 04-governance-operating-model, 09-measurement-kpis, 10-roadmap-maturity
- **Sources**: [S-001]

## DR-100 – Measurement data foundation

- **Status**: accepted
- **Date**: 2026-11-23
- **Context**: No single Microsoft report covers all dimensions; several sources keep 7 to 30 days of history [S-442]; audit records hold per-user data and stay 180 days in Audit (Standard) [S-103], [S-454]; the Copilot Cost Management API is beta [S-435]; and Microsoft offers no API, including beta, for the Copilot Chat, Cowork, and Agents usage reports [S-466].
- **Options considered**: A store from the pilot; per-user data in the store; one restricted load step for row-level extracts; Microsoft-side aggregates only.
- **Decision**: Foundation and Controlled pilot combine in-product reports manually into the KPI scorecard, which is the evidence of record; from Production, a consolidated measurement data store (technology the organization's choice) holds group-level data only, operated by the platform owner with contents decided by the program lead and quarterly access reviews (decided 2026-11-23). Short-history sources are snapshotted monthly (under 13 months) or weekly (30 days or less), with optional early snapshots at the controlled pilot. One restricted load step aggregates every row-level extract to the section 07 minimum group size (agents with fewer than 10 users merged) and deletes it at the latest 7 days after extraction; the Copilot usage report user table and the Copilot Dashboard export are never loaded. Purview audit feeds control KPIs, investigations, and a monthly agent and plugin breakdown through a monthly audit query (decided 2026-11-23). Analysis decisions (2026-11-23): one managed identity per pull with least-privilege permissions, `AuditLogsQuery.Read.All` recorded as a quarterly section 04 exception, and a load-step identity that looks up Entra group attributes with `User.Read.All` and keeps no mapping table; a write-only drop zone for manual and delegated extracts; labels and access logging for the landing area, store, and views, with a tag fallback where labels aren't supported; Power BI templates only in a restricted analyst workspace; Cowork measures from the custom consumption query, with derived values reconciled monthly against the Consumption Dashboard; Cowork tasks by group only where identifiable reports are approved; measurement automations High tier with a Medium service level, owned by the platform owner; the cost pipeline on the beta Cost Management API with the admin center export as fallback.
- **Consequences**: Gate evidence stays reproducible without an early pipeline; no per-user data reaches the store or a view; section 03 showback and unit economics read the store. Implementation checks (2026-11-24): Fabric and Power BI items take sensitivity labels, but labels on Azure Data Lake files exist only as preview Microsoft Purview Data Map metadata while Purview data governance is retiring, so a resource tag is the recommended fallback [S-478], [S-479]; the custom consumption query names Azure Data Lake as an output without setup steps, so delivery is tested at build time with the Fabric dataflow and copy job as the alternative [S-428]; the Viva Insights "Cowork task" metric is Consumption Dashboard only, so Cowork tasks stay on the monthly Cowork CSV [S-420]; report name concealment for the Cowork report isn't documented on its page, so concealment is assumed and Cowork tasks by group keep the privacy approval [S-159], [S-180].
- **Affects**: 03-licensing-and-cost, 05-security-compliance-responsible-ai, 09-measurement-kpis
- **Sources**: [S-442], [S-103], [S-454], [S-435], [S-466], [S-478], [S-479], [S-420], [S-159], [S-180], [S-428]

## DR-101 – Measurement privacy rules

- **Status**: accepted
- **Date**: 2026-11-23
- **Context**: Section 07 set group-level adoption reporting with report name concealment (DR-080). Value studies, surveys, cost, and security reporting need the same trust. The customer is the data controller for advanced analysis and may need works council approval [S-155]; the Viva Insights identification policy can surface named employees [S-430]; end-user opt-out doesn't apply to Copilot usage data [S-424].
- **Options considered**: Allow individual evaluation with safeguards; no exceptions; consent for all collection.
- **Decision**: Copilot and Cowork data is never used to evaluate or rank individual employees, with no exceptions; per-user data serves only the section 03 license review and section 05 investigations. Survey and time-study participation is voluntary and announced in a measurement notice; the section 05 privacy assessment decides the legal basis (analysis decision 2026-11-23). Retention: aggregated history 3 years, raw survey and time-study responses 90 days after the window, raw row-level extracts per the restricted load step rule. A quarterly organization-level summary for all employees; works council consultation where required; the identification policy is not created unless the privacy assessment approves it, and never for evaluation. Extends DR-080.
- **Consequences**: Employees see what is measured and why; no view holds per-user data. Cross-section alignment (2026-11-24): section 07 change management now names both permitted per-user uses, the section 03 license review and section 05 incident investigations, instead of the license review only.
- **Affects**: 05-security-compliance-responsible-ai, 07-adoption-change, 09-measurement-kpis
- **Sources**: [S-155], [S-430], [S-424]

## DR-102 – Measurement content placement and diagram replacement

- **Status**: accepted
- **Date**: 2026-11-23
- **Context**: Section 09 had one page with a KPI table and two diagrams; 18 deferred entries in sections 03, 07, 08, 09, and 10 pointed to it.
- **Options considered**: Extend the single page; one page per user story; flat pages with one reader question each.
- **Decision**: Rewrite the section overview and add eight pages: KPI catalog, targets and thresholds, value measurement, reviews and actions, data sources, measurement data foundation, measurement privacy, and reporting views with six audience views. Links that cite a KPI definition move to the KPI catalog; the deferred entries are resolved or replaced; section 10 points to the gate hold rule and section 07 wave planning to the comparison-wave constraint; measurement terms enter the glossary. D-09-01 and D-09-02 are replaced by D-09-01 to D-09-18, and `measurement-sources.drawio.svg` is deleted.
- **Consequences**: One home per measurement topic; other sections link instead of restating.
- **Affects**: 03-licensing-and-cost, 04-governance-operating-model, 05-security-compliance-responsible-ai, 06-extensibility, 07-adoption-change, 08-integration-workflows, 09-measurement-kpis, 10-roadmap-maturity, 12-appendix
- **Sources**: [S-001]

## DR-103 – Section 10 page set and single homes

- **Status**: accepted
- **Date**: 2026-11-24
- **Context**: Section 10 had one page with the stage table, an evidence pack paragraph, and two diagrams; six deferred entries in sections 07, 08, 09, and 10 pointed to it, and sections 06, 07, and 08 quote its evidence clauses.
- **Options considered**: Extend the single page; one page per stage; flat pages with one reader question each.
- **Decision**: Rewrite the section overview and add eight pages: stage criteria, maturity assessment, gate reviews, evidence packs, roadmap planning, capabilities and controls, federation, and sustain and revert. Section 10 is the single home of the stage criteria and the evidence pack template. The how-to-produce tables in sections 04, 06, 07, and 08 may quote clause text as a label, word for word (first-letter case aside) and linked to the stage criteria page, and a change to a clause updates those labels in the same change. Links that cite gate criteria move to the stage criteria page. D-10-01 and D-10-02 are replaced by D-10-01 to D-10-18, and `maturity-controls.drawio.svg` is deleted.
- **Consequences**: One home per roadmap topic; other sections link instead of restating; quoted labels stay in sync.
- **Affects**: 03-licensing-and-cost, 04-governance-operating-model, 05-security-compliance-responsible-ai, 06-extensibility, 07-adoption-change, 08-integration-workflows, 09-measurement-kpis, 10-roadmap-maturity, 12-appendix
- **Sources**: [S-001]

## DR-104 – Stage criteria changes

- **Status**: accepted
- **Date**: 2026-11-24
- **Context**: The stage table had evidence clauses for six dimensions, some criteria that could not be marked met or not met, and mandatory controls outside the gate check.
- **Options considered**: Keep the table as is; rewrite all clauses; change only what the clarifications and analysis decided.
- **Decision**: Add a measurement evidence clause per stage and champion coverage to the adoption clauses, with an ADO-L pass-or-fail row in section 09. Define several business units, two stable release cycles (with the monthly section 06 cadence), operational acceptance, and agentic processes within limits as testable criteria. Tag each criterion with a level (organization or business unit) and a class (mandatory control, control criterion, or other). Each stage's mandatory controls are control criteria of its own gate and include the section 05 baseline controls assigned to that stage for the risk tiers in use; a control already shown by a clause is evidenced by that clause, with one pack item. The Production release criteria and the pipeline-dependent mandatory controls are not applicable when no Medium- or High-tier item exists. "Baselines recorded (VAL-L)" moves from the Foundation cross-cutting row to the Foundation measurement clause. Criteria change control: AI council approval, a decision log entry, effect from the next gate, one quarter to meet a new mandatory control; a change to a section 05 baseline control's stage or minimum tier is a criteria change.
- **Consequences**: Every criterion can be assessed; gates check the controls they rely on; section 05 stays the home of the control list.
- **Affects**: 05-security-compliance-responsible-ai, 06-extensibility, 07-adoption-change, 09-measurement-kpis, 10-roadmap-maturity, 12-appendix
- **Sources**: [S-001]

## DR-105 – Widened Controlled pilot objective

- **Status**: accepted
- **Date**: 2026-11-24
- **Context**: The Controlled pilot objective was "built-in capabilities and skills-only plugins first", while the clarifications place agents, Cowork, connectors, custom integrations, and pay-as-you-go agents in the pilot for named groups.
- **Options considered**: Keep the narrow objective; open everything at Production; widen the pilot for named pilot groups with controls.
- **Decision**: The Controlled pilot validates scenarios with named groups: built-in capabilities, skills-only plugins, agents in Copilot Chat, Cowork through a spending policy, prebuilt connectors, custom integrations, and pay-as-you-go agents, each with its controls; waves follow from Production. Copilot Chat is available to all employees from Foundation; personal skills come with Copilot Chat and Cowork access under the section 06 rule. The autonomy rule covers agents and Cowork only [S-087], [S-485], [S-045].
- **Consequences**: Pilots can prove value of integrations and agents early, limited to named groups.
- **Affects**: 06-extensibility, 07-adoption-change, 08-integration-workflows, 10-roadmap-maturity, 12-appendix
- **Sources**: [S-087], [S-485], [S-045]

## DR-106 – Foundation agent access

- **Status**: accepted
- **Date**: 2026-11-24
- **Context**: Agent access stays off at Foundation, but Microsoft doesn't document whether the admin center User access setting covers unlicensed Copilot Chat users or stops Agent Builder creation, which can't be turned off separately while agents are on (verified 2026-11-24).
- **Options considered**: User access "No users" without a test; a tested restriction with a fallback; allow agents on public data at Foundation.
- **Decision**: At Foundation, set User access to "Specific users or groups" with only the platform team's test group, set Agent Builder sharing to "No users", and keep pay-as-you-go billing off. Evidence is a recorded tenant test with an unlicensed and a licensed test account; a failed test is recorded as a section 04 exception with an expiry and compensating controls (no org-wide sharing, weekly registry review) (plan decision 2026-11-24).
- **Consequences**: The undocumented part is proven per tenant; the gap is visible in the revalidation checklist.
- **Affects**: 04-governance-operating-model, 10-roadmap-maturity, 12-appendix
- **Sources**: [S-087], [S-265], [S-485]

## DR-107 – Maturity assessment

- **Status**: accepted
- **Date**: 2026-11-24
- **Context**: Programs need a repeatable way to place an organization and list gaps; many organizations start without the North Star.
- **Options considered**: A maturity score; a questionnaire; the stage exit criteria only.
- **Decision**: The assessment uses the exit criteria (including mandatory controls) only, marked met, not met, or not applicable with inventory proof; no score. Placement counts from Foundation and places the organization in the first stage whose exit criteria are not all met. Organization criteria count for a business unit while the organization meets them. The program lead runs it before each gate, when a unit joins, after an organization revert, and yearly; a routine assessment checks the next gate's criteria plus the mandatory controls of the current and passed stages.
- **Consequences**: Placement is evidence-based and never skips an earlier gap.
- **Affects**: 10-roadmap-maturity, 12-appendix
- **Sources**: [S-001]

## DR-108 – Gate decisions and risk acceptance

- **Status**: accepted
- **Date**: 2026-11-24
- **Context**: Gates had three results and no rule for conditions, names, or overall risk acceptance; the executive sponsor was not a glossary role.
- **Options considered**: Keep advance, hold, revert; add results per case; a full decision option set.
- **Decision**: Seven results: placement, advance, advance with conditions, hold, target confirmed, scoped revert, organization revert. A gate takes the name of the stage it closes and checks the exit criteria and mandatory controls of that stage plus the mandatory controls of earlier stages. Conditions are allowed only for "other" criteria, due within one quarter. Business owners' section 04 risk acceptances are linked; the security and compliance reviewer rates the overall residual risk; the executive sponsor accepts it, which adds the executive sponsor to the glossary roles [S-094].
- **Consequences**: Gate outcomes are comparable and residual risk has one accountable owner.
- **Affects**: 04-governance-operating-model, 10-roadmap-maturity, 12-appendix
- **Sources**: [S-094]

## DR-109 – Evidence packs

- **Status**: accepted
- **Date**: 2026-11-24
- **Context**: Sections 07, 09, and 10 deferred evidence pack templates to section 10.
- **Options considered**: Free-form packs; one template for all gates; a template per gate with fixed items.
- **Decision**: One template per gate plus placement and target confirmed variants: the KPI extract with the section 09 fields, test and rollback results, an audit sample recorded as Microsoft Purview search criteria, date, count, and result, a cost report, risk acceptance, the operational acceptance handover at the Production gate, one item for the mandatory controls of earlier stages, and one item per clause. Readings are dated within 90 days; approvals stay valid until changed. Group-level data only; packs are kept 3 years; owner-supplied evidence is used where Microsoft offers no report.
- **Consequences**: Packs can be assembled the same way at every gate without per-user data.
- **Affects**: 07-adoption-change, 09-measurement-kpis, 10-roadmap-maturity, 12-appendix
- **Sources**: [S-454]

## DR-110 – Roadmap defaults

- **Status**: accepted
- **Date**: 2026-11-24
- **Context**: The roadmap had no structure, owners, horizons, or durations.
- **Options considered**: A calendar plan; a fixed annual plan; a rolling roadmap tied to gates.
- **Decision**: Five workstreams with owners (cost owner; platform owner for governance and extensibility; security and compliance reviewer; enterprise architect for integration; program lead for adoption, measurement, continuous evaluation, and the overall roadmap). A rolling roadmap: next quarter committed, two quarters planned, up to 18 months indicative. A target stage per organization and business unit, with Scale a valid end state and target confirmed when its criteria are met. Typical durations (Foundation 1 to 2 months, Controlled pilot 3 to 4, Production 3 to 6, Scale 6 to 12) are planning estimates; Microsoft publishes no program stage durations (verified 2026-11-24). Known Microsoft changes are planned in through Message center [S-222].
- **Consequences**: Roadmap items tie to gate criteria; dates move when a gate holds.
- **Affects**: 10-roadmap-maturity, 12-appendix
- **Sources**: [S-222]
- **Amended by**: DR-143 (2026-12-05)

## DR-111 – Federation across business units and regions

- **Status**: accepted
- **Date**: 2026-11-24
- **Context**: Section 10 had no rule for business-unit stages, joining units, or regions.
- **Options considered**: Units at their own pace; one organization stage only; an organization stage that caps unit stages.
- **Decision**: The organization holds one stage; from Scale each business unit holds its own stage, never above the organization's. Units live at the organization's Production gate take Scale; later units start at Controlled pilot or take a fast track that the AI council approves; a failed fast-track check leads to conditions or a scoped revert to Controlled pilot. Regions hold no stage; residency, legal, and works council requirements are entry requirements. Integrations roll out by pattern and risk tier, with a financial services example.
- **Consequences**: Federated delivery without weakening controls; units can't overtake the organization.
- **Affects**: 05-security-compliance-responsible-ai, 07-adoption-change, 08-integration-workflows, 10-roadmap-maturity, 12-appendix
- **Sources**: [S-001]

## DR-112 – Targeted re-checks and reverts

- **Status**: accepted
- **Date**: 2026-11-24
- **Context**: The old guidance said to re-run the gate review after major changes and to revert on breaches without defining scope.
- **Options considered**: Repeat full gates; re-check only affected criteria; no re-check.
- **Decision**: "Re-gate" is replaced by the targeted re-check: risk triggers get an extra AI council review within 10 business days; planned triggers (major Microsoft change, policy change affecting a control or criterion, expired exception) are prepared monthly and decided quarterly. A problem holds the next gate by default; scoped revert comes first; an organization revert happens only when a mandatory control fails organization-wide beyond its section 05 containment target. The path back re-evidences only the failed criteria. Business units above the new organization stage drop to it and return with it. Revert actions name their Microsoft control, including that blocking an agent doesn't revoke connected-service permissions [S-086], [S-374].
- **Consequences**: Stages stay current without repeated full gates; reverts are proportionate.
- **Affects**: 04-governance-operating-model, 05-security-compliance-responsible-ai, 10-roadmap-maturity, 12-appendix
- **Sources**: [S-086], [S-374]

## DR-113 – Microsoft's Agentic AI adoption maturity model

- **Status**: accepted
- **Date**: 2026-11-24
- **Context**: DR-037 stated that no Microsoft source defines a maturity model. Microsoft now publishes the Agentic AI adoption maturity model with five levels and five pillars for Microsoft Copilot experiences and agents, which Microsoft advises against using as a one-time assessment, a scorecard, or a single overall score (verified 2026-11-24) [S-484], [S-495].
- **Options considered**: Ignore it; map its levels as gate criteria; reference it as a diagnostic with an indicative mapping.
- **Decision**: Name the model once on the section 10 overview as a Microsoft diagnostic, with an indicative mapping (Foundation 100 to 200, Controlled pilot 200, Production 300, Scale 400, Agentic enterprise 400 to 500) labeled a North Star interpretation; it may inform the target stage and the yearly assessment and is never a gate criterion. The five stages stay a North Star design; no Microsoft 365 Copilot-specific maturity model exists (plan decision 2026-11-24). Amends the context of DR-037.
- **Consequences**: Readers can relate the stages to Microsoft's model without mixing levels into gate decisions.
- **Affects**: 10-roadmap-maturity, 12-appendix
- **Sources**: [S-484], [S-495]

## DR-114 – Release audiences and Agent 365 licensing by stage

- **Status**: accepted
- **Date**: 2026-11-24
- **Context**: Stage controls needed release audiences and an Agent 365 license position; Frontier is preview without SLA or HIPAA BAA coverage, and Deferred release covers listed services only (verified 2026-11-24).
- **Options considered**: No stage rule; Frontier for all pilot users; audiences and licensing per stage.
- **Decision**: Frontier only for named pilot groups and the section 07 Frontier subset, kept away from regulated data [S-223]; Standard release by default; Deferred release where time is needed, for the services it covers, with coverage of Copilot Chat, agents, and Cowork not documented by Microsoft [S-224]. The Agent 365 core registry and block are used at every stage; section 05 High-tier Agent 365 controls apply from Production; Agent 365 risk signals (Microsoft 365 E7 or Agent 365) are required for unattended agents at Agentic enterprise [S-081], [S-082]. The Microsoft controls by stage table maps each setting to a stage criterion (mandatory control, section 05 baseline control, or clause); other settings are labeled "recommended, not a gate criterion" (analysis decision 2026-11-24).
- **Consequences**: Preview features stay with named groups; the Agent 365 purchase is tied to a stage.
- **Affects**: 03-licensing-and-cost, 05-security-compliance-responsible-ai, 07-adoption-change, 10-roadmap-maturity, 12-appendix
- **Sources**: [S-223], [S-224], [S-081], [S-082]

## DR-115 – Release cadence and operational acceptance

- **Status**: accepted
- **Date**: 2026-11-24
- **Context**: The Production criteria "two stable release cycles" and "operational acceptance" had no definition, and section 06 stated no release cadence.
- **Options considered**: Leave them open; define them in section 06; define them in section 10 with a cadence default in section 06.
- **Decision**: The section 06 pipeline releases monthly by default (North Star default, adjustable, home in section 06); a stable cycle is a scheduled release with REL-L and REL-O on track, no unplanned rollback, and no critical incident; two consecutive stable cycles meet the criterion. Operational acceptance is a handover signed by operations and support and co-signed by the business owner.
- **Consequences**: Both Production criteria can be marked met or not met.
- **Affects**: 06-extensibility, 10-roadmap-maturity, 12-appendix
- **Sources**: [S-001]

## DR-116 – Decision rights for the roadmap and stage gates

- **Status**: accepted
- **Date**: 2026-11-24
- **Context**: Section 10 has the AI council approve the roadmap and target stages and decide every stage gate, while the section 04 responsibility allocation had one row, "Roadmap, adoption, and measurement", with the program lead accountable and the AI council informed.
- **Options considered**: Leave section 04 unchanged; make the AI council accountable for the whole row; add a row for roadmap approval and stage gate decisions.
- **Decision**: Section 04 gains the row "Roadmap and target stage approval, and stage gate decisions": the AI council is accountable, and the program lead and business-unit governance leads do the work. The existing row becomes "Roadmap upkeep, adoption, and measurement" and stays with the program lead. The AI council forum lists the roadmap and stage gates among its decisions, and section 09 quotes the renamed row. Section 10 also drops an unrecorded planning rule that placed mandatory controls and cross-cutting criteria in the workstream of their producing page; the program lead assigns their owners, as in the maturity assessment worked example. In the federation integration sequence, multi-agent hand-offs follow the custom integrations rule (named pilot groups from the Controlled pilot, waves from Production) rather than a separate Production start.
- **Consequences**: Sections 04 and 10 name the same approver, and no new stage default is added for hand-offs.
- **Affects**: 04-governance-operating-model, 09-measurement-kpis, 10-roadmap-maturity, 12-appendix
- **Sources**: [S-001]

## DR-117 – Agent 365 tool control and conditions-based rules licensing

- **Status**: accepted
- **Date**: 2026-11-24
- **Context**: Sections 04, 05, 06, and 08 said tenant-wide tool control needs Microsoft Agent 365 or Microsoft 365 E7, and section 04 listed conditions-based rules as included with Microsoft 365 plans, following the service description as registered on 2026-11-13 (see DR-013). The service description dated 2026-11-16 (updated 2026-11-21) marks control of which tools Copilot and Microsoft platform agents can access tenant-wide as a core capability included with the Microsoft cloud subscription, and conditions-based lifecycle rules as premium only [S-081] (verified 2026-11-24).
- **Options considered**: Keep the earlier statements until the next revalidation; correct only section 10; correct each statement in place.
- **Decision**: Correct each statement in place as a minimal factual correction: tenant-wide tool control is included with Microsoft 365 plans; conditions-based rules need Agent 365 or Microsoft 365 E7. The source register note for S-081 is refreshed.
- **Consequences**: Blocking tools tenant-wide needs no Agent 365 license; automatic ownerless-agent rules do, and the section 04 monthly manual registry review remains the fallback without it.
- **Affects**: 04-governance-operating-model, 05-security-compliance-responsible-ai, 06-extensibility, 08-integration-workflows, 12-appendix
- **Sources**: [S-081]
- **Amended by**: DR-132 (2026-11-25)

## DR-118 – Section 11 page set, title, and single homes

- **Status**: accepted
- **Date**: 2026-11-25
- **Context**: The foundation section 11, "Continuous feature evaluation", was one page with a five-step process, eight criteria, and a worked example, while sections 03 and 05 to 10 deferred test packs, model selection, automation items, detection rules, and evaluation topics to it.
- **Options considered**: Deepen the single page; split it by process step; an overview plus pages by question, covering Microsoft changes and the organization's own agents and extensions.
- **Decision**: Section 11 becomes an overview plus nine pages: change intake, evaluation criteria, pilots and release timing, adoption decisions, quality evaluation, model evaluation, automation catalog, detection rules, and process and currency. The title becomes "Continuous evaluation and improvement"; the folder stays `11-continuous-evaluation` because other pages link it. The section runs two loops: Microsoft and vendor changes, and the quality of the organization's own agents and extensions. It resolves the automation items and detection rules other sections deferred to it. Diagrams D-11-01 and D-11-02 are replaced and `feature-intake.drawio.svg` is deleted. Single homes stay where they are: decision rights, forums, risk tiers, decision times, and exceptions in section 04; threat protection and incident response in section 05; pre-release tests and recertification triggers in section 06; the Frontier subset, communication templates, and training in section 07; the Message center ITSM intake and hosting in section 08; KPI definitions and thresholds in section 09; release audiences, the capability unlock table, change tests, and targeted re-checks in section 10.
- **Consequences**: Each evaluation topic has one home page; other sections link it, and the link text that names section 11 changes with the title.
- **Affects**: 01-vision-and-scope, 03-licensing-and-cost, 05-security-compliance-responsible-ai, 06-extensibility, 07-adoption-change, 08-integration-workflows, 09-measurement-kpis, 10-roadmap-maturity, 11-continuous-evaluation, 12-appendix
- **Sources**: [S-001]

## DR-119 – Change intake and early signal

- **Status**: accepted
- **Date**: 2026-11-25
- **Context**: Message center promises at least 30 days' notice only when admins must act [S-222] and now often posts on launch day [S-497]; service descriptions, licensing terms, and third-party vendors change outside Message center.
- **Options considered**: Message center only; Message center plus the Microsoft Copilot Roadmap; all release sources with owners and cadences.
- **Decision**: The platform owner reviews all sources weekly, except service descriptions and licensing terms, which the cost owner checks monthly and logs as change items that the platform owner triages from the day they are logged. Message center posts arrive daily through the section 08 ITSM intake. The Microsoft Copilot Roadmap is the early signal, read through its RSS feed or the release communications MCP server [S-498]. Every relevant change is triaged within 5 business days of its post, or of being logged when there is no post, and there is one evaluation record per feature. The section 06 vendor review gains a notice clause: material changes announced at least 30 days ahead; a vendor that won't commit is accepted only through a section 04 exception with an owner, compensating controls, and an expiry of at most 90 days.
- **Consequences**: Changes are seen before launch day where Microsoft announces them on the roadmap; vendor changes enter the same triage.
- **Affects**: 06-extensibility, 08-integration-workflows, 11-continuous-evaluation, 12-appendix
- **Sources**: [S-222], [S-497], [S-498]

## DR-120 – Evaluation criteria and scoring

- **Status**: accepted
- **Date**: 2026-11-25
- **Context**: The foundation listed eight criteria without a scoring scale and classified changes as low, medium, or high risk.
- **Options considered**: A weighted overall score; pass, concern, or fail per criterion with blocking criteria; a checklist without scores.
- **Decision**: Ten criteria: value, risk and data, control coverage, cost, support and training, availability, reversibility, stage fit, accessibility, and legal and works council (accessibility and legal and works council are new; support becomes support and training). Each is scored pass, concern, or fail, with no overall score; risk and data, control coverage, legal and works council, and availability are blocking. Scoring rules cover blocking and non-blocking fails, stage fit, cost (with a value-case exception approved by the cost owner), and availability. Evidence that Microsoft doesn't document is scored concern with a revalidation item; for a blocking criterion it is confirmed by a tenant test, the pilot, or, for a change without a scoping control, early observation before adoption, and a blocking criterion still unconfirmed at decision time counts as a fail; a non-blocking criterion with unconfirmed evidence can be adopted with a condition to confirm it within 90 days. Control coverage includes the Conditional Access target for a new app or service principal. Records have a shared and a restricted part and are kept 3 years, with test run logs kept 12 months. The section 04 risk tiers replace the foundation's low, medium, or high classification. The one scale reads: pass when the evidence answers the criterion's question, concern for a partial gap or evidence not yet confirmed, fail when the evidence shows the criterion isn't met; stage fit fails when the section 10 capability unlock table places the capability in a later stage; the 3-year retention runs from the day the record closes.
- **Consequences**: One record can be filled from one page, and a fail on a blocking criterion can't be outweighed by value.
- **Affects**: 11-continuous-evaluation, 12-appendix
- **Sources**: [S-001]

## DR-121 – Pilots and release timing

- **Status**: accepted
- **Date**: 2026-11-25
- **Context**: Microsoft manages most rollouts; a pilot is possible only where an admin control scopes who gets a change, and Deferred release covers only some services [S-224].
- **Options considered**: Pilot every change; pilot only where a scoping control exists; no pilots.
- **Decision**: A pilot runs only where a scoping control exists; otherwise early observation replaces it. Generally available changes are piloted for 2 weeks with a Microsoft Entra group of the Frontier subset plus affected users; Frontier or preview features for at least 4 weeks with the Frontier subset only, with no regulated data or production processes [S-223]. A pilot may be extended once. A passed pilot of a Frontier or preview feature keeps it with the Frontier subset, with no adoption wave, until general availability. The pilot result rule, at most 3 concurrent pilots per audience, and business change freezes apply. Deferred release is used only for the services and tags it covers [S-499]; a recorded pilot pauses the decision clock. A pilot is mixed when no Critical or High incident was caused by the feature and no blocking criterion turned to fail, but a success measure or a support blocker is still open (one extension); it fails on such an incident or a blocking fail (defer or decline, with rollback). During a business change freeze no pilot starts or widens.
- **Consequences**: Pilots are run where Microsoft allows them, and the remaining changes are watched and prepared for.
- **Affects**: 07-adoption-change, 10-roadmap-maturity, 11-continuous-evaluation, 12-appendix
- **Sources**: [S-223], [S-224], [S-499]

## DR-122 – Adoption decisions

- **Status**: accepted
- **Date**: 2026-11-25
- **Context**: The foundation named the program lead for low and medium risk changes and the AI council for high risk ones, with adopt, defer, or decline as options, and had no option for changes Microsoft rolls out without an off switch.
- **Options considered**: Keep the foundation's decision makers and options; use the section 04 decision rights by risk tier with an extended option set.
- **Decision**: Seven options: adopt, adopt with conditions, extend the pilot, defer, decline, retire or replace, and accept and prepare. Decision makers follow the section 04 risk tiers and forums: Low the platform owner, Medium the design authority and publishing board, High or a major Microsoft change the AI council. A change announced ahead is decided before it reaches users, within the section 04 decision times counted from the triage outcome "evaluate"; a launch-day change or one first seen at rollout is decided within the section 04 decision time from that outcome, using early observation; a recorded pilot pauses the clock, early observation doesn't. Conditions cover only non-blocking criteria and are due within 90 days. Deferrals carry a revisit date. A business unit may take its own decision only for a meaningful regulatory reason, never preference. An emergency switch-off is confirmed or reversed within 5 business days. Every decision is communicated, including declines and deferrals.
- **Consequences**: Decisions follow the governance forums already in place, and changes without an off switch are prepared for instead of being declined on paper.
- **Affects**: 04-governance-operating-model, 07-adoption-change, 10-roadmap-maturity, 11-continuous-evaluation, 12-appendix
- **Sources**: [S-001]

## DR-123 – Off until evaluated and Cowork model templates

- **Status**: accepted
- **Date**: 2026-11-25
- **Context**: New Microsoft agents and tools, new AI providers, and new Cowork models can reach users through admin defaults [S-087], [S-255], [S-231]; the foundation's worked example disabled a new Cowork model tenant-wide.
- **Options considered**: Accept Microsoft defaults; turn everything off tenant-wide; keep new items off or limited where a control exists and pilot them through scoped policies.
- **Decision**: New models, providers, Microsoft agents, and tools stay off or limited until evaluated where a control exists. Changes to admin controls are recorded before and verified after rollout; a new setting for a new model, provider, agent, or tool stays off until evaluated, and a change that weakens a mandatory control goes to the section 10 targeted re-check. Cowork spending policies use customized model templates: a new model goes first into the template of a pilot spending policy that wins the selection order, then into production templates [S-063]. This replaces the foundation worked example of disabling a new Cowork model tenant-wide.
- **Consequences**: Pilot users get new Cowork models without changing everyone else's experience.
- **Affects**: 10-roadmap-maturity, 11-continuous-evaluation, 12-appendix
- **Sources**: [S-063], [S-087], [S-231], [S-255]

## DR-124 – Continuous quality evaluation

- **Status**: accepted
- **Date**: 2026-11-25
- **Context**: Sections 05 and 06 deferred test packs and evaluation metrics to section 11, and section 10 makes continuous evaluation and model-change regression mandatory controls at Agentic enterprise.
- **Options considered**: Re-test only at recertification; run full packs for every item after every change; tiered test packs with impact-based selection.
- **Decision**: Test packs by risk tier build on the section 06 pre-release tests, each category naming the test it builds on. Security categories must pass 100%, and quality stays at or above the item's baseline, with Relevance and Coherence never below Microsoft's default threshold of 3 of 5. Scheduled runs by tier are joined by impact-based trigger runs. The maker/developer owns the pack, the platform owner runs it, and the Copilot center of excellence provides templates. Red-team sets are handled by category only. Preview test tools are allowed, with the Evaluations CLI v2 as the default, and High-tier security categories also need a non-preview path. Test run costs sit in a separate test spending policy and are recharged to business units by item count through section 03. The section 06 recertification triggers for model, connector or MCP server, and host cover the owner's own changes; Microsoft-side and vendor-side changes are re-tested through section 11 trigger runs, and tool changes trigger recertification whoever makes them.
- **Consequences**: The two section 10 mandatory controls can be evidenced, and test effort scales with risk and impact.
- **Affects**: 05-security-compliance-responsible-ai, 06-extensibility, 07-adoption-change, 09-measurement-kpis, 10-roadmap-maturity, 11-continuous-evaluation, 12-appendix
- **Sources**: [S-001]

## DR-125 – Model evaluation

- **Status**: accepted
- **Date**: 2026-11-25
- **Context**: Microsoft updates the models behind Copilot and Cowork and doesn't communicate every model change [S-504]; AI subprocessors are announced 30 days ahead [S-503]; sections 06 and 08 deferred model selection for custom-engine agents to section 11.
- **Options considered**: Treat model changes like any feature change; add model and provider checks and a model list for custom-engine agents.
- **Decision**: Model and provider changes in Copilot and Cowork are evaluated for data handling, residency, and subprocessor notice. The enterprise architect keeps an approved model list for custom-engine agents, reviewed quarterly, with selection criteria. A replacement is evaluated at least 30 days before a model retires, or within 10 business days of a shorter notice.
- **Consequences**: Model changes are caught even when Microsoft doesn't announce them, and makers choose from a reviewed list.
- **Affects**: 06-extensibility, 08-integration-workflows, 11-continuous-evaluation, 12-appendix
- **Sources**: [S-503], [S-504]

## DR-126 – Automation catalog

- **Status**: accepted
- **Date**: 2026-11-25
- **Context**: Sections 03, 07, 09, and 10 deferred the automation of recurring program tasks to section 11; some Microsoft APIs for them are beta or preview, such as the Copilot Cost Management API [S-380].
- **Options considered**: Automate nothing until generally available APIs exist; automate everything at once; one catalog row per task with a manual procedure and a stage from which it is automated.
- **Decision**: One catalog row per deferred program task, with a manual procedure from the stage its home page introduces it. Store feeds (source snapshots, the restricted load step, the KPI extract) are automated from Production; license and adoption tasks and evidence pack assembly from Scale. Beta or preview APIs are used where they're the only programmatic option, labeled, with a manual fallback; showback runs on the beta Copilot Cost Management API from Production and moves to generally available APIs when Microsoft releases them.
- **Consequences**: Automation starts when the program needs it, and every task keeps a fallback.
- **Affects**: 03-licensing-and-cost, 07-adoption-change, 09-measurement-kpis, 10-roadmap-maturity, 11-continuous-evaluation, 12-appendix
- **Sources**: [S-380]

## DR-127 – Detection rule categories

- **Status**: accepted
- **Date**: 2026-11-25
- **Context**: Section 05 deferred detection rules and hunting queries for AI incidents to section 11.
- **Options considered**: Publish query content; leave detection to section 05; detection rule categories without query content.
- **Decision**: Seven detection rule categories, each with its Microsoft data source, a typical section 05 severity range and playbook, and the actual severity set at triage. The credit consumption category covers suspected misuse only; routine credit alerts stay with the section 03 cost review. The security and compliance reviewer owns the categories and operations and support runs them; they are reviewed quarterly, after each AI incident, and after each major Microsoft change. No query content is published.
- **Consequences**: Detection is planned and owned without exposing query content.
- **Affects**: 03-licensing-and-cost, 05-security-compliance-responsible-ai, 11-continuous-evaluation, 12-appendix
- **Sources**: [S-001]

## DR-128 – Process targets, prioritization, and section 09 measures

- **Status**: accepted
- **Date**: 2026-11-25
- **Context**: The evaluation process had no targets, and section 09 had no measure of how evaluation keeps pace with Microsoft changes.
- **Options considered**: No targets; targets in section 11 only; targets in section 11 with two measures added to section 09.
- **Decision**: Process targets: 90% of relevant changes triaged within 5 business days; 95% of changes announced ahead decided before they reach users; 90% of launch-day changes decided within the section 04 decision time from the triage outcome "evaluate", less any pilot period, reported separately; no open item older than 60 days without a revisit date. Changes not announced ahead count toward the launch-day target, and a period with nothing to count is "no qualifying changes" and on track. A backlog priority order applies. Section 09 gains GOV-O measure (5) "changes announced ahead decided before they reach users" (baseline at the Controlled pilot, at least 95% from Production, band 10%) and QUA-L measure (4) "re-tests passed after Microsoft changes" (security categories 100%, band 0; quality at or above baseline for at least 90% of items at Production and Scale and 95% at Agentic enterprise, band 10%), approved under the section 09 KPI change control.
- **Consequences**: The program can show whether evaluation keeps up with Microsoft's pace.
- **Affects**: 09-measurement-kpis, 11-continuous-evaluation, 12-appendix
- **Sources**: [S-001]

## DR-129 – Section 10 testable definitions and placeholder labels

- **Status**: accepted
- **Date**: 2026-11-25
- **Context**: Section 10 names "continuous evaluation" and "model-change regression" as Agentic enterprise mandatory controls without testable definitions, and labeled section 11 a placeholder.
- **Options considered**: Define them in section 11; define them in the section 10 testable definitions table.
- **Decision**: Both definitions are added to the section 10 testable definitions table under the section 10 criteria change control (AI council approval; applies from the next gate), with the section 11 process targets counted on the figures for the last full quarter. The "placeholder" labels for section 11 are removed from the roadmap planning page and diagram D-10-12.
- **Consequences**: The two mandatory controls can be marked met or not met.
- **Affects**: 10-roadmap-maturity, 11-continuous-evaluation, 12-appendix
- **Sources**: [S-001]

## DR-130 – Register refreshes and glossary corrections

- **Status**: accepted
- **Date**: 2026-11-25
- **Context**: Verification on 2026-11-24 found newer page dates, redirected URLs, a retitled page, and changed facts in registered sources, and two glossary entries that no longer matched Microsoft's pages [S-497], [S-499]; the section 09 pages also carried the specification's decision tags.
- **Options considered**: Leave them until the next revalidation; correct them now as minimal factual corrections.
- **Decision**: Source notes are refreshed for S-006, S-024, S-063, S-103, S-116, S-119, S-227, S-231, S-238, S-380, and S-457; redirected URLs are recorded for S-118, S-134, S-231, and S-268; S-238 is retitled, and the section 05 statement that Defender real-time protection needs an Agent 365 license is corrected, because the current page covers Foundry agents in preview and states no license requirement. Two further statements are corrected the same way: the section 05 claim that DLP for Copilot needs E5 (the current Purview service description limits E5 to DLP that restricts Copilot from processing files and emails and makes DLP for prompts available to all Copilot and Copilot Chat users), and the section 08 claim that the Copilot Cost Management API is delegated only (its permission type is not yet confirmed). The glossary entries "Message center" and "Standard release and Deferred release" are corrected. The decision tags on the section 09 pages are removed as an editorial correction; the decision log keeps the trail.
- **Consequences**: The registers match Microsoft's pages as verified, without restructuring any section.
- **Affects**: 05-security-compliance-responsible-ai, 08-integration-workflows, 09-measurement-kpis, 12-appendix
- **Sources**: [S-497], [S-499], [S-227], [S-236], [S-380]
- **Amended by**: DR-132 (2026-11-25)

## DR-131 – Revalidation levels

- **Status**: accepted
- **Date**: 2026-11-25
- **Context**: The revalidation checklist and the section 04 "Feature revalidation" row described different cadences, and Message center changes arrive weekly or on launch day [S-222].
- **Options considered**: Revalidate the full checklist before each review; revalidate quarterly only; two levels.
- **Decision**: Before each design authority review (every 2 weeks), the platform owner brings the relevant changes from the weekly section 11 review and re-checks the revalidation checklist's "Before each review" items. The full checklist runs quarterly before the steering review, with the program lead accountable. The section 04 "Feature revalidation" row and the checklist introduction are aligned as minimal corrections, and the checklist's Product Terms item moves to the licensing and cost items because the cost owner checks licensing terms monthly.
- **Consequences**: Fast-changing facts are re-checked every two weeks and the whole North Star every quarter.
- **Affects**: 04-governance-operating-model, 11-continuous-evaluation, 12-appendix
- **Sources**: [S-222]

## DR-132 – Agent 365 tool control and Defender real-time protection licensing

- **Status**: accepted
- **Date**: 2026-11-25
- **Context**: After DR-117, five section 06 statements still said tenant-wide tool and MCP server control needs Microsoft Agent 365 or Microsoft 365 E7. DR-130 treated the licensing of Defender real-time protection for agents as undocumented because its own page names no license, so sections 05 and 11 disagreed with each other. The service description dated 2026-11-18 (updated 2026-11-25) lists control of which tools (plugins, skills, connectors, Microsoft MCP servers) Copilot and Microsoft platform agents can access tenant-wide as a core capability, and Defender detection, alerts, and tool-invocation blocking for agents as needing Agent 365 or E7 [S-081] (verified 2026-11-25).
- **Options considered**: Keep the statements until the next revalidation; correct each statement in place.
- **Decision**: Correct each statement in place as a minimal factual correction: tenant-wide tool control is included with Microsoft 365 plans, and control of non-Microsoft MCP servers is not listed; Defender real-time protection for agents needs Agent 365 or Microsoft 365 E7. The S-081 and S-227 register notes are refreshed.
- **Consequences**: Sections 05, 06, and 11 state the same licensing; containment through tool blocking needs no Agent 365 license, while Defender blocking does.
- **Affects**: 05-security-compliance-responsible-ai, 06-extensibility, 11-continuous-evaluation, 12-appendix
- **Sources**: [S-081], [S-227]

## DR-133 – Section 02 page set, building block catalog, and component names

- **Status**: accepted
- **Date**: 2026-11-26
- **Context**: Section 02 was a single foundation page, written before sections 03 to 11 and verified on 2026-11-13. Sections 03 to 11 are now the single homes of their topics, and readers need one architecture overview that links them. Microsoft Learn now names the product "Microsoft Copilot" (DR-025, DR-028).
- **Options considered**: Keep one overview page; an overview plus one page per architecture view; rename the components after the Learn naming.
- **Decision**: An overview plus seven view pages: context and capabilities; logical architecture; solution architecture; integrations; dependencies and maturity; data, identity, and security flows; operations, governance, and adoption. The seven component names stay. A catalog of 44 building blocks, each named with its owning section's terms and linked to one owning page in sections 03 to 11, lives on the logical architecture page, next to six program functions; the traceability view is its index, and every content page of sections 03 to 11 is reachable from section 02. Diagrams show the full end state (the Agentic enterprise stage), and preview and Frontier building blocks are drawn like any other. A single production tenant is assumed, and section 02 has no worked example of its own. Microsoft Agent 365 is shown in its primary component, the Control plane (DR-008), with its secondary roles named. The eighth row "Adoption and enablement" becomes the "Adoption program" program function: it leaves the glossary's architecture components table and the traceability view's component table, which keeps the seven components the validator checks, and a second "Program functions" table lists all six program functions.
- **Consequences**: Section 02 summarizes and links, and sections 03 to 11 stay the single homes. A change that adds, renames, or removes a building block, realizing product, or integration path in sections 03 to 11 updates section 02 in the same change.
- **Affects**: 02-target-architecture, 12-appendix
- **Sources**: [S-001], [S-020]

## DR-134 – OpenAI-operated models and SpaceXAI models in compliance and privacy

- **Status**: accepted
- **Date**: 2026-11-26
- **Context**: Microsoft Learn documents two model providers that section 05 doesn't list. OpenAI-operated models are a Microsoft subprocessor, available from 2026-07-09 and on for eligible commercial customers since 2026-07-24 unless set to "No users"; they're inside the EU Data Boundary but excluded from in-country processing commitments [S-549]. SpaceXAI models are an opt-in independent processor for Copilot Cowork, outside the DPA, Product Terms, residency commitments, SLA, and Customer Copyright Commitment [S-550]. DR-060 keeps the optional data-handling settings on; DR-123 keeps new providers off until evaluated.
- **Options considered**: Leave section 05 unchanged until the next revalidation; add both providers with Microsoft's defaults only; add both with North Star defaults.
- **Decision**: A minimal factual addition to section 05: the compliance and privacy settings table, recommendation, EU Data Boundary statement, and D-05-18; the control baseline; and the section 05 overview's defaults sentence. North Star defaults, adjustable: OpenAI-operated models on, like Anthropic models (DR-060), and turning them off needs a documented reason approved by the AI council; SpaceXAI models off until evaluated in section 11 (DR-123). Section 02 shows both in the Microsoft-connected services boundary.
- **Consequences**: Section 05 keeps four optional settings on and one provider off until evaluated; the revalidation checklist tracks both providers.
- **Affects**: 02-target-architecture, 05-security-compliance-responsible-ai, 12-appendix, D-05-18
- **Sources**: [S-549], [S-550]

## DR-135 – Architecture principles and decisions at a glance

- **Status**: accepted
- **Date**: 2026-11-26
- **Context**: Section 02 needs five to seven platform architecture principles and a short list of the decisions that shape the architecture. Section 01's guiding principles will be rewritten after sections 02 to 12.
- **Options considered**: Restate section 01's guiding principles; link them only; state platform principles linked to the decisions that apply them.
- **Decision**: Six platform principles on the context and capabilities page, each linked to the decisions that apply it: one platform, two experiences (DR-008, DR-087); permissions are the boundary (DR-058, DR-062); a Control plane from the first pilot (DR-013, DR-057, DR-117, DR-132); reuse before build, and AI prepares while the system approves (DR-085, DR-087, DR-090); off until evaluated, with evidence before scale (DR-037, DR-114, DR-123); observable by default (DR-100). Next to them, 19 curated decisions grouped by layer. A decision is architecture-shaping when it fixes a component's realizing product, a trust boundary, an integration path, a dependency, or a platform-wide default. Section 01's guiding principles are linked, not restated.
- **Consequences**: Readers see why the architecture is shaped this way without reading every record; each row links its record and names the latest amendment.
- **Affects**: 02-target-architecture
- **Sources**: [S-001]

## DR-136 – AI-generated illustrations

- **Status**: accepted
- **Date**: 2026-11-26
- **Context**: Section 02 should be visually appealing, while the constitution requires editable sources and official icons that are never redrawn.
- **Options considered**: Let the image model draw product icons; commit PNG illustrations only; compose an icon-free generated background with official icons in an editable SVG.
- **Decision**: About four illustrations (hero, integrations map, trust boundaries, maturity journey) in addition to, never instead of, the diagrams. The image tool generates only an icon-free, text-free background, which is scaled to about 1200 pixels wide and embedded as JPEG in an SVG composition; that SVG is both the editable source and the displayed image, at most about 400 KB. Official icons are placed on top unmodified, with product names; each illustration is labeled "Illustrative", has alt text, and makes no claim beyond the page text and diagrams. The raw generated image stays outside the repository.
- **Consequences**: Illustrations help recognition without becoming a design authority; adding one needs a recorded reason.
- **Affects**: 02-target-architecture
- **Sources**: [S-002], [S-003], [S-005], [S-073]
- **Amended by**: DR-142 (2026-11-30)

## DR-137 – North Star enterprise architecture diagram on the overview

- **Status**: accepted
- **Date**: 2026-11-26
- **Context**: Section 02 shows the platform in seven views, but no single picture shows how the eleven North Star sections relate to the platform and to the maturity path, the overarching view an enterprise architect presents first.
- **Options considered**: Replace the poster D-02-02; add the picture to the documentation home; add a second product-specific diagram to the section 02 overview.
- **Decision**: Add D-02-17 "North Star enterprise architecture" to the section 02 overview, next to the poster. Sections 01 to 06 run down the left and 07 to 11 down the right as numbered cards that name what each section covers; the middle shows the seven components with their main building blocks under the catalog names, with Observability as a column; the five maturity stages and their stage gates run along the bottom. Official icons only, labeled neutral shapes where none exist, and no detail restated from sections 03 to 11. The id is appended so that D-02-01 to D-02-16 stay stable.
- **Consequences**: The overview carries two product-specific diagrams. The map follows the catalog, the section titles, and the maturity stages, and changes with them under the same-change rule.
- **Affects**: 02-target-architecture
- **Sources**: [S-002], [S-003], [S-005], [S-073]
- **Amended by**: DR-141 (2026-11-30)

## DR-138 – Section 01 as one vision page with outcome objectives

- **Status**: accepted
- **Date**: 2026-11-26
- **Context**: The foundation page of section 01 was a placeholder written before sections 02 to 11 matured: five pillars, the constitution principles restated as guiding principles, audiences for nine of the thirteen roles, and a scope diagram that drew platform internals. Sections 02 to 11 are final, and sections 02 and 07 rely on section 01 for the program vision, the guiding principles, and the organizational objectives that wave outcomes serve.
- **Options considered**: An overview with subpages; one page that also presents the sections as strategic and core design areas; one page without design areas that links the North Star enterprise architecture (D-02-17).
- **Decision**: One page carries the section. The vision is "From assisted work to delegated work: one trusted Copilot and Cowork platform that every employee uses, every leader can measure, and the organization keeps current." Five outcome-based strategic objectives replace the pillars, each with a desired outcome, two or three realizing Microsoft products, KPI dimensions, delivering sections, and one accountable owner; objective 5 is owned by the platform owner, consistent with section 04's decision rights, section 09's Reuse owner, and section 11's currency owner. Six guiding principles map to the section 02 platform principles, and "Trust first" opens with Zero Trust and least privilege by default. Five stakeholder groups cover the thirteen canonical roles with their starting pages. No design areas appear; readers who want the architecture follow D-02-17. The "Vision on a page" poster (D-01-02) appears after the case for change and in full under Diagrams, and its principle chips and stage chevrons name their realizing products and capabilities; the generic diagram "From vision to outcomes" (D-01-01) shows the evidence loop back to the objectives. Three illustrations have distinct motifs and reasons: the hero shows the destination to catch the reader, the journey shows the path through the five stages in a composition different from section 02's, and the outcomes image shows people benefiting next to the stakeholder table; the hero and journey illustrations carry no product icons or product names, and the journey keeps its stage labels. At most three Microsoft-reported figures from the 2026 Work Trend Index give the case for change and are never targets. Dated product status appears once, under Known limitations. The page targets about 1,600 words, with a stop at 1,700, and the documentation home copies the vision and scope sentences word for word.
- **Consequences**: Section 01 is the single home of the program vision, strategic objectives, guiding principles, scope, and role-based reading paths. Section 02's known limitation about the rewrite is removed, `north-star-scope.drawio.svg` is deleted, and the diagram index lists the new D-01-01 and D-01-02.
- **Affects**: 01-vision-and-scope, 02-target-architecture, 12-appendix
- **Sources**: [S-001]

## DR-139 – Other Copilot-branded products and personal accounts out of scope

- **Status**: accepted
- **Date**: 2026-11-26
- **Context**: "Copilot" is a family name, and stakeholders ask whether other Copilot-branded products are covered. Sections 02 to 11 never mention them, and Learn now names the work app "Microsoft Copilot", like the consumer app.
- **Options considered**: Rely on the general rule that other AI platforms are out of scope; name the products as caveats where they touch Microsoft 365 data; name them once as out of scope.
- **Decision**: The North Star covers Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork for work or school accounts on any supported client. GitHub Copilot [S-556], Microsoft Security Copilot [S-555], and Copilot in Dynamics 365 and Power Platform [S-557] are out of scope and named once in section 01. Personal Microsoft accounts are out of scope, including Cowork for personal accounts and the consumer Copilot app [S-021]. A request to bring one of them into the program follows the section 04 exception path. This complements DR-003.
- **Consequences**: Readers can classify these requests from section 01 alone; the names are re-checked with the revalidation checklist.
- **Affects**: 01-vision-and-scope, 12-appendix
- **Sources**: [S-555], [S-556], [S-557], [S-021]

## DR-140 – Copilot logo in the README banner

- **Status**: accepted
- **Date**: 2026-11-28
- **Context**: The repository's landing page should make Copilot recognizable at first sight. Constitution Principle II requires icons from official Microsoft icon sets, unmodified, and since version 1.3.0 allows a product's official logo as a recorded logo exception when no set has its icon. On 2026-11-28 none of the sets has a Microsoft 365 Copilot icon: Azure Public Service Icons V25, the Microsoft 365 architecture icons, Microsoft Entra architecture icons, Power Platform icons (whose only Copilot icon is Copilot Studio's, out of scope), and Dynamics 365 icons.
- **Options considered**: No icon, with "Microsoft 365 Copilot" set large in the banner; the Microsoft 365 "Bot" glyph, labeled; the Copilot logo that Microsoft Learn serves, as a recorded logo exception.
- **Decision**: The README banner shows the Copilot logo from Microsoft Learn [S-558], unmodified and scaled uniformly, once and only in the banner, as a logo exception under constitution Principle II (version 1.3.0). The banner otherwise follows the DR-136 method (an icon-free, text-free generated background in an editable SVG), without the "Illustrative" label, because it conveys no architecture content.
- **Owner**: repository maintainer
- **Expires**: 2027-11-28, or earlier when Microsoft publishes an official Copilot icon in one of its architecture icon sets; each quarterly compliance review re-checks the icon sets, and the owner renews or closes the exception at expiry.
- **Consequences**: The README ends with a trademark and non-endorsement line; the pull request description documents the logo exception and the constitution amendment; the revalidation checklist carries the quarterly re-check. No other page uses the logo.
- **Affects**: README (repository root), 12-appendix
- **Sources**: [S-558], [S-002], [S-003], [S-005], [S-073]
- **Amended by**: DR-142 (2026-11-30)

## DR-141 – Icon coverage: relaxed icon rule, icon register, and icon checks

- **Status**: accepted
- **Date**: 2026-11-30
- **Context**: On 2026-11-30, 308 labeled neutral shapes stood in 82 of the 97 product-specific diagrams, and 28 labels showed more than one icon across diagrams. Official icon sets have no icon for most Microsoft 365 products shown [S-002], [S-005], [S-073].
- **Options considered**: Keep placeholders where no official icon exists; official icons and logos only, with placeholders elsewhere; a relaxed rule with an icon register.
- **Decision**: Icons follow the relaxed rule in five steps: official icon; the product's or its family's logo, or, for a named Microsoft product with no icon and no usable logo, its own distinct glyph, kept on the revalidation checklist; feature glyph; third-party logo where allowed; and concept glyph. The glyph libraries are the Microsoft 365 glyphs [S-002], then Fluent UI System Icons [S-559]. One icon register maps every product, feature, and concept to one icon, and every row has its own icon except family logos. Empty placeholders become icon nodes, and placeholders with a product name inside become icon chips. Existing icons are aligned. The validator fails on unlisted placeholders, on one name with different icons, on register variants with different icons, and on two rows sharing an icon file.
- **Consequences**: 97 diagrams regenerated; Legends link the register; Microsoft Purview, Microsoft Defender XDR, Microsoft Defender for Cloud Apps, Microsoft Defender for Office 365, Microsoft Graph, Microsoft Teams, Outlook, SharePoint, OneDrive, Microsoft Edge, Viva Engage, Viva Insights, Viva Pulse, Viva Learning, and the Microsoft 365 admin center show a distinct glyph and stay on the revalidation checklist; contributors add rows to the register for new items. The register's icon sheet is one editable draw.io file that embeds each icon twice, so it is exempt from the 400 KB diagram limit (about 890 KB).
- **Affects**: 01-vision-and-scope to 11-continuous-evaluation, 12-appendix
- **Sources**: [S-002], [S-003], [S-005], [S-073], [S-559]

## DR-142 – Logo exceptions in diagrams

- **Status**: accepted
- **Date**: 2026-11-30
- **Context**: Constitution 1.4.0 allows recorded logo exceptions: Microsoft logos, family logos, and third-party logo symbols. Microsoft's trademark guidance says logos and product icons need a license [S-565]; vendors publish their own terms [S-561], [S-562], [S-563], [S-564].
- **Options considered**: No logos; logos only for Microsoft products; logos wherever the owner's published guidelines allow.
- **Decision**: The diagrams and illustrations use the logos in the table below, unmodified, symbol only, light-background variant, with the trademark section of the icon register and Legend attributions for third-party logos. Not used: the SharePoint, Office, and Edge files on Microsoft Learn (raster, outdated, or not renderable); the Anthropic and GitHub logos (their guidelines require prior approval) [S-563], [S-564]; the SpaceXAI symbol (implementation decision 2026-12-01: the vendor's guidelines now provide only SpaceX marks under the name SpaceX Super Intelligence, which don't match the name Microsoft Learn uses) [S-562]. Mitigations for Microsoft's license requirement for its logos and product icons [S-565]: each logo is a recorded exception in the table below; the icon register's trademark section carries Microsoft's trademark footnote and the third-party attributions; the logos imply no endorsement by, or affiliation with, their owners; and each quarterly compliance review re-checks the sources and the vendors' guidelines.

  | Product or vendor | Logo source | Kind | Owner |
  |---|---|---|---|
  | Microsoft 365 Copilot | [S-558] | logo exception | repository maintainer |
  | Copilot Chat, Copilot Cowork, Work IQ | [S-558] | family logo | repository maintainer |
  | Exchange Online | [S-560] | logo exception | repository maintainer |
  | OpenAI | [S-561] | third-party logo | repository maintainer |

- **Owner**: repository maintainer
- **Expires**: 2027-11-30, or earlier for a logo when an official icon is published; each quarterly compliance review re-checks the sources and the vendors' guidelines, and the owner renews or closes the exception at expiry.
- **Consequences**: Microsoft 365 Copilot, Copilot Chat, Copilot Cowork, and Work IQ show the Copilot logo; Exchange Online shows the Exchange logo; OpenAI shows its Blossom symbol with an attribution; SpaceXAI and Anthropic show the "AI model provider" glyph and GitHub the "source repository" glyph. The quarterly re-check covers SpaceXAI's brand and naming and switches to a logo once they settle.
- **Affects**: 01-vision-and-scope to 11-continuous-evaluation, 12-appendix
- **Sources**: [S-558], [S-560], [S-561], [S-562], [S-563], [S-564], [S-565]

## DR-143 – Engineering project portfolio

- **Status**: accepted
- **Date**: 2026-12-05
- **Context**: Sections 01 to 11 document about 750 gaps (gap inventory snapshot 2026-12-05), and section 10 turns assessment gaps into roadmap items, but no page listed the engineering work needed to run Copilot and Cowork at scale, or how Copilot and Cowork themselves can help.
- **Options considered**: A page in section 10; a page in section 11 next to the automation catalog; a new section 13; an interim appendix page.
- **Decision**:
  - An interim appendix page, [Engineering projects](./engineering-projects.md), owned by the enterprise architect; moving it into a section later is a new decision.
  - Scope: Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork for work or school accounts. Copilot Studio (DR-139), Microsoft Security Copilot, and Copilot in Dynamics 365 and Power Platform aren't proposed as tools, GitHub Copilot isn't named, and gaps that exist only for non-commercial clouds or the organization-specific annex are excluded.
  - North Star default, adjustable: organizations take on the projects whose gaps their maturity assessment finds; stage criteria are unchanged, and gates advance on evidence.
  - Gaps come from exit criterion clauses (judged per clause), Deferred detail entries, known limitations, manual procedures, the organization's choices, and statements that Microsoft doesn't document something; a snapshot gap inventory stays with the feature specification.
  - One project per fundable build outcome, built once for the organization, extended per business unit, with regional instances where residency requires; only existing architecture components.
  - Three classes, Copilot or Cowork, Combined, and Automation only, derived from labeled work steps; custom-engine agents and Work IQ API callers count as tools.
  - Copilot and Cowork run only under the person's own account, with the Microsoft 365 Admin agent read-only under an admin's own roles; they hold no admin roles and change no tenant configuration, licenses, or access; they read group-level data only; their output is reviewed before it is sent, published, or used. Scheduled runs are allowed under the person's own account, and every send, post, or change waits for the person's approval: section 04 classes unattended actions without approval as High autonomy, and DR-059 keeps Cowork's built-in approvals, so no action is pre-authorized.
  - A capabilities used table states each capability's license, status, and data boundary once; further tables hold acknowledged items (inclusive, relevance to be judged), content work, Microsoft product gaps that block or limit a project, and catalog task enhancements, each naming the project that builds the task's automation.
  - Projects that no gate criterion needs are placed at the stage their source page names, or Scale, with gate criterion "none", planned after the items their stage's gate needs and never enabling a capability ahead of its controls; this extends DR-110's rule that roadmap items tie to gate criteria.
  - Success measures use an existing KPI or exit criterion where one fits, otherwise a labeled completion check; the page defines no KPIs.
  - Ids are never reused; retired projects are listed.
- **Consequences**: The validator checks the page like a section page and enforces the portfolio rules; contributors state in pull requests whether gap changes affect the page; the quarterly review re-checks preview and planned claims, product gaps, and the acknowledged items' relevance.
- **Affects**: 10-roadmap-maturity, 11-continuous-evaluation, 12-appendix, D-12-01, D-12-02, D-12-03
- **Sources**: [S-001], [S-021], [S-487], [S-538], [S-572], [S-573]

## DR-144 – Copilot settings register

- **Status**: accepted
- **Date**: 2026-12-11
- **Context**: Section 02 lists Copilot settings and release preferences as a building block, but no page said which settings Copilot > Settings in the Microsoft 365 admin center holds, which value to choose, for whom, and why. The control baseline default settings decide only web search, AI providers, Cowork browsing, and in-product feedback. The current Learn page lists the settings but no longer states most Microsoft defaults [S-486].
- **Options considered**: A new page in section 05, linked from the control baseline; a new page in section 08 as tenant configuration; a register table on the control baseline page.
- **Decision**:
  - Home: [Copilot settings baseline](../05-security-compliance-responsible-ai/copilot-settings-baseline.md), a section 05 page linked from the control baseline default settings. Every entry Learn lists under Copilot > Settings and the Copilot app experience controls becomes a row [S-486].
  - North Star default, adjustable: each row with a North Star value gives exactly one value per maturity stage, with one line each for why, the trade-off, when to deviate, and who approves the deviation.
  - Six value classes: On, Scoped to groups, Off until evaluated, Off (decided), Fixed by Microsoft, and Linked elsewhere. Off (decided) is a deliberate Off at every stage, used for self-service purchases [S-580], [S-587] and for standing diagnostics log submissions, which send prompts and responses and override user feedback policies [S-486], [S-584]. People Skills stays Off until evaluated, held Off until the section 09 privacy review approves a change, because turning it off again later deletes historical user-level data [S-581].
  - Values that another page or a companion baseline owns are linked, not restated; out-of-scope entries are listed with a link (DR-139). New data flows and AI capabilities stay off until a section 11 evaluation.
  - Coverage test: before rollout, the security and compliance reviewer exercises the feature with a test identity and synthetic data, checking labeling where supported and matching audit evidence and DLP enforcement. In Foundation, Pages, Notebooks, and code previews are explicitly Disabled for rollout while a scoped test runs [S-575]. Check the actual storage for Pages and Notebooks: OneDrive for new content, `Loop` only for legacy SharePoint Embedded content [S-576], [S-577]. Evidence that the intended retention policy covers each tested storage location is required too; without it, the Pages and Notebooks rollout stays Disabled. Screen and camera sharing is tested within the section 11 evaluation while production remains Off; its documentation makes no DLP or audit coverage claim [S-582]. Missing evidence keeps the rollout setting Off and is recorded as a known limitation.
  - Where current Learn doesn't state a Microsoft default, the row says "Not stated on Learn" with the verification date, and its verification step records the tenant's observed state at Foundation; superseded pages aren't cited.
  - Approver split, extending the control baseline rule (DR-060): the AI council approves deviations for settings that change a data flow, a provider, or a user-facing AI capability; the platform owner approves operational deviations, consulting the cost owner first for self-service purchases. Fixed by Microsoft and Linked elsewhere rows have no approver.
  - *Microsoft Copilot in admin centers* deliberately differs from Microsoft's default, where the Microsoft 365 Admin agent is pre-installed for all admins [S-573]: off at Foundation until a section 11 evaluation, then on for all admins from Controlled pilot, tenant-wide because Learn documents no group scope for the setting [S-486]. Earlier use needs the AI council.
  - Copilot Frontier stays off at Foundation and opens for the section 07 Frontier subset from Controlled pilot, the stage section 10 already sets; the register doesn't change that default [S-223].
  - Group names stay `<placeholder>` values, and the register holds no tenant identifiers.
- **Consequences**: An AI Administrator configures a new tenant from one page, and a reviewer compares a tenant with it at each gate, a manual procedure listed on the engineering projects page. The validator checks the register's tables and its revalidation checklist entries, and every row is re-checked with the revalidation checklist.
- **Affects**: 05-security-compliance-responsible-ai (Copilot settings baseline, control baseline), 12-appendix (revalidation checklist, engineering projects)
- **Sources**: [S-223], [S-486], [S-573], [S-575], [S-576], [S-577], [S-580], [S-581], [S-582], [S-584], [S-587]

## DR-145 – Prove connector access before widening the audience

- **Status**: accepted
- **Date**: 2026-12-15
- **Context**: DR-085 sets the pattern, but limiting a pilot audience does not prove which items each user can read. A synced connection's access mode cannot be edited after creation [S-331], and incremental crawls miss permission changes [S-274].
- **Options considered**: Accept setup defaults and release to everyone, rely on incremental crawls alone, or verify access in stages and refresh permissions on a schedule. The first risks oversharing before detection; the second can leave revoked access in the index.
- **Decision**: Apply these North Star defaults to the first connections:
  - **Setup**: Check licensing, source ownership and [risk tier](../04-governance-operating-model/risk-tiers.md) before deployment. Use synced connections for searchable content and federated lookups for live data under the user's identity [S-163], [S-164]. Give any ingestion account only the permissions it needs. Its application owner rotates the credential and keeps it in a vault.
  - **Access**: In Custom setup, select "Only users with access to the content" [S-274]. After creation, verify that Your connections > Permissions shows "Only people with access to this data source" [S-331], and test the default identity mapping. The security and compliance reviewer must approve access or mapping changes that widen visibility, in addition to [tier approval](../04-governance-operating-model/approvals-and-exceptions.md#approval-workflow-by-tier). Never make sensitive properties retrievable, even by exception.
  - **Everyone**: If permissions cannot be mapped, consider this exception only for content below High sensitivity. Before creation, the source data owner must confirm in writing that every employee can already read every included item. The security and compliance reviewer must then approve that scope. Record both decisions. If the conditions fail, use an approved live lookup or omit the source. A scope change invalidates the evidence; widening the audience never grants this exception.
  - **Crawls**: Run a daily full crawl for synced connections to limit the delay after access revocation. Keep Microsoft's default incremental schedule where supported. Only the security and compliance reviewer can sign off on a weekly exception, and only when a large or rate-limited source cannot sustain daily crawls. The platform owner approves timing changes within the cadence. After a permission fix, verify a successful full crawl and retest. For live lookups, retest directly.
  - **Release**: Start with a validation group in Controlled pilot. Have two group members query the same item: only the one with source access may receive it. For approved "Everyone" connections, instead prove that an included item is returned and a harmless excluded item is neither indexed nor returned. The reviewer must confirm all applicable checks and [wave closure](../05-security-compliance-responsible-ai/oversharing-remediation.md#wave-closure-criterion) covering the source before the pilot wave. From Production, the platform owner reviews pilot results and repeats checks before each wider release. Missing evidence blocks expansion.
  - **Evidence**: Keep one decision per connection in the organization's governance record, not in Git. Record the source, application and data owners, pattern, tier and approval, region, classification, approved content scope, access mode, identity mapping, retrievable properties, crawl schedule, audience and wave. Link test evidence and approvals, never credentials. For each [exception](../04-governance-operating-model/approvals-and-exceptions.md#exception-process), record the owner, rationale, compensating controls, approver and expiry (at most 90 days). Reviewer sign-off does not replace the AI council's exception approval.
- **Consequences**: Staging adds review time and daily full crawls increase source load. Permission changes can wait up to one day for the next scheduled full crawl (seven days with the exception), plus processing, delays and retries. For the wrong access mode, restrict exposure, delete and verify deletion, then re-create with explicit permissions in Custom setup [S-331]. Start again with the validation group, a full crawl and fresh evidence.
- **Affects**: 04-governance-operating-model, 05-security-compliance-responsible-ai, 06-extensibility, 08-integration-workflows, 10-roadmap-maturity, 11-continuous-evaluation
- **Sources**: [S-163], [S-164], [S-274], [S-331] (verified 2026-12-14)

## DR-146 – Evidence and controls for SharePoint oversharing waves

- **Status**: accepted
- **Date**: 2026-12-14
- **Context**: The [oversharing wave](../05-security-compliance-responsible-ai/oversharing-remediation.md#oversharing-wave-process) needs a consistent way to distinguish exposure from a broad grant, verify a fix between reports and decide when an interim restriction counts toward closure (DR-062, [S-096]).
- **Options considered**: Restrict every broadly shared site, wait for a new report after every fix, or match each grant to the affected file and verify changes directly. The first disrupts legitimate collaboration; the second ties wave timing to report availability.
- **Decision**: Keep the seven-step wave and its closure criterion. Put operator instructions in a linked section 05 baseline. The following thresholds and deadlines are North Star decisions, not Microsoft defaults.
  - **Rate the grant.** Only unintended access to files labeled Confidential or higher triggers remediation on report evidence. Broad exposure is high; exposure to unintended named users or groups is medium. Broad access to confirmed unlabeled files is low. If the label report is unavailable and the owner can't confirm a broadly shared file's label, record a medium evidence gap, not confirmed exposure. Assign an owner and due date to all medium and low findings.
  - **Verify the fix.** Between runs, use a content management assessment and permissions snapshot each at most 30 days old, plus fresh activity reports. A pre-fix snapshot can't verify a fix. Check current permissions and links, date the evidence and reconcile it at the first eligible rerun. Separately, export custom Purview DSPM results before their 30-day expiry [S-106].
  - **Limit discovery.** Prefer fixing permissions. For discovery alone, use temporary Restricted Content Discovery (RCD) if it takes effect in time. The feature article includes recently accessed files [S-658], unlike the license summary [S-092]. Verify actual organization-wide search and Copilot results, not the setting or use of an open document.
  - **Limit access.** If access must narrow or RCD will be late, use temporary Restricted Access Control (RAC) only with a reviewer-verified group. Membership doesn't grant permission [S-659]. For a site restricted by design, the security and compliance reviewer approves permanent RAC and the site owner records it in the annex and reviews the group annually. For OneDrive, remove broad links directly, without a temporary exception.
  - **Retire Restricted SharePoint Search.** New enablement has been blocked since 2026-07-31 [S-660]. Fix affected sites or verify interim RCD before turning it off.
  - **Track approval separately from protection.** Require an owner, compensating controls and an [AI council exception](../04-governance-operating-model/approvals-and-exceptions.md#exception-process) of at most 90 days for RCD or stopgap RAC. Bring it back at least 20 business days before expiry. Renewal needs a new approval. If approval lapses before the fix, keep the restriction, record an open high finding and block the next wave until fixed. Remove temporary restrictions only after verifying the fix.
  - **Stage enforcement.** Start with Specific people and View at Foundation to limit unintended grants. Simulate ownership, inactivity and attestation policies at Foundation and before each Controlled pilot wave. Review the impact before activating all three at Production and keeping them active at Scale [S-092].
- **Consequences**: The label threshold can miss sensitive but unlabeled files. Tracking lower-rated findings keeps that risk visible. Simulation delays enforcement but reduces unintended site locks. A restriction never completes an owner review: pending reviews and high findings without a verified fix or effective, actively approved coverage each block closure.
- **Affects**: 04-governance-operating-model (exceptions), 05-security-compliance-responsible-ai (oversharing remediation, D-05-11, D-05-12), 10-roadmap-maturity (Foundation evidence), 12-appendix (EP-01)
- **Sources**: [S-092], [S-096], [S-106], [S-658], [S-659], [S-660]

## DR-147 – Agent access and feedback by stage

- **Status**: accepted
- **Date**: 2026-12-15
- **Context**: The Copilot register links agent configuration to section 04. A publisher category describes origin, not certification. Group scoping doesn't isolate individual publishers or independently prevent agent creation.
- **Options considered**: Open external access at Scale; keep it off with a tested exception. Expand access to everyone at Production; retain wave groups through Production.
- **Decision**: Keep Microsoft and organization categories on and *built by external publishers* off. Require proof of isolation and AI council approval before any category exception. Follow DR-106 at Foundation, then pilot and wave groups. Use all users at Scale only without an active category exception. Keep developer feedback off at Foundation, then limit it to selected reviewed internal agents. External feedback requires separate approval. Keep sharing decisions in sections 06 and 10.
- **Consequences**: Rollout and partner onboarding take longer. Existing shares need separate checks. The [settings register](../04-governance-operating-model/agent-365-settings.md#agent-365-settings) links each choice to its rationale and revalidation key rather than duplicating values in DR-144's register.
- **Affects**: 04-governance-operating-model, 05-security-compliance-responsible-ai, 06-extensibility, 10-roadmap-maturity
- **Sources**: [S-083], [S-087], [S-265], [S-486], [S-667]

## DR-148 – Enforce agent protections independently of template selection

- **Status**: accepted
- **Date**: 2026-12-15
- **Context**: Custom template guidance describes a picker but also states preview, Frontier and support limits. [S-086] and [S-088] disagree about AI Administrator access package rights. Template edits don't establish retroactive enforcement.
- **Options considered**: Rely on a custom High template now; apply the default to all tiers and enforce High additions directly; substitute manual review for missing controls.
- **Decision**: Use the default for every tier. Complete setup before Medium and High publication. Require verified licensing, Entra authentication and runtime evidence at High, including direct Conditional Access and access packages. Use separate specialists, not AI Administrator alone. Move both additions into a High template at revalidation only after general availability is confirmed. Verify existing identities after each one-time bulk run.
- **Consequences**: Specialists must validate each service. Without advanced licensing, use monthly manual review and section 05 safeguards, but hold High publication. An inventory check can't prove enforcement.
- **Affects**: 04-governance-operating-model, 05-security-compliance-responsible-ai, D-04-19, D-04-20
- **Sources**: [S-081], [S-086], [S-087], [S-088], [S-093], [S-322], [S-668]

## DR-149 – Registry decisions and ownership deadlines

- **Status**: accepted
- **Date**: 2026-12-15
- **Context**: DR-052's ownership deadline can fall between reviews. A temporary transfer can clear the ownerless card. Neither age nor a rule match authorizes a request decision.
- **Options considered**: Depend on scheduled reviews and automated matches; track event dates and require recorded decisions before acting.
- **Decision**: Tier approvers decide each request, scope expansion, unblock and restore. The platform owner authorizes routine actions within scope. A non-maker AI Administrator executes them, blocking immediately in an incident and recording the decision afterward. Review manager transfers, unused ownerless agents and stale publish requests weekly. Reject a batch only when every match has a recorded rejection. At ownership loss schedule day 30. Block unresolved cases then regardless of usage and delete if unresolved 30 days after actual block. Reconcile publisher records and tags monthly against DR-068's catalog.
- **Consequences**: Operators track separate dates for ownership loss, block and soft deletion. Manual follow-up remains necessary even with premium automation. The runbook is available now; EP-06 still owns automation.
- **Affects**: 04-governance-operating-model, 06-extensibility, 12-appendix, D-04-19, D-04-20
- **Sources**: [S-081], [S-082], [S-086], [S-087], [S-089], [S-667]

## DR-150 – Consent for MCP servers and connectors

- **Status**: accepted
- **Date**: 2026-12-15
- **Context**: The built-in low-impact option includes tenant-registered apps. MCP registration approval doesn't grant tenant-wide consent, and a reviewer isn't necessarily authorized to grant permissions.
- **Options considered**: Use the built-in policy; require admin consent for everything; restrict self-consent with a custom policy and review requests centrally.
- **Decision**: Section 05 owns [consent and evidence](../05-security-compliance-responsible-ai/identity-baseline.md#consent-and-evidence). Require both a verified publisher and low-impact delegated permissions. Enable the admin consent workflow with the platform owner and security and compliance reviewer, notifications, reminders and 14-day expiry. Apply DR-152 to grants. Microsoft Graph application permissions require AI council approval before a designated Global Administrator grants them in the workflow.
- **Consequences**: Internal apps may need review. Missing evidence or approval prevents a grant. Expired requests need resubmission, even if tier review is still underway.
- **Affects**: 05-security-compliance-responsible-ai, 06-extensibility
- **Sources**: [S-084], [S-109], [S-643], [S-644], [S-645], [S-651], [S-652]

## DR-151 – Conditional Access by token subject

- **Status**: accepted
- **Date**: 2026-12-15
- **Context**: DR-095 requires Cowork coverage but the Office 365 app list doesn't prove it. A human policy misses agent users, and a single agent block with approved exclusions cannot stop an approved identity at High risk.
- **Options considered**: Keep the section 08 examples; rely on suite membership and one agent block; publish one section 05 reference set with explicit resource and subject checks.
- **Decision**: Section 05 owns the [reference policies](../05-security-compliance-responsible-ai/identity-baseline.md#reference-conditional-access-policies); section 08 owns operational readiness. Keep DR-095's two targets. If the worldwide host app can't be selected by ID, require All resources for the same cohort, record the expanded scope and verify impact and audience before enforcement.
  - Require MFA and compliance for users, phishing-resistant MFA and compliance for admins. Separate sign-in risk from internal user remediation and the external user block. Exclude recovery accounts. Exceptions expire.
  - After Foundation report-only review, enforce from Controlled pilot. Keep agent approval and High risk independent: no approval exclusions without active risk enforcement. Agent users have a separate block from Production. Agent risk and agent-user targeting are preview (verified 2026-12-15).
- **Consequences**: Other apps can require compliant devices under the fallback. Weekly E3 review cannot enforce risk policies. E3 plus Agent 365 without P2 blocks even approved app-only agents from pilot and admits no agent users.
- **Affects**: 05-security-compliance-responsible-ai (D-05-25, D-05-26), 08-integration-workflows
- **Sources**: [S-113], [S-114], [S-244], [S-312], [S-322], [S-618], [S-619], [S-622], [S-623], [S-627], [S-629], [S-630], [S-637]

## DR-152 – Admin roles and activation limits

- **Status**: accepted
- **Date**: 2026-12-15
- **Context**: A single admin role per product overgrants access. An AI Administrator can change who requests a spending policy but can't create one. Designating a consent reviewer doesn't authorize a grant. E3 without Privileged Identity Management (PIM) can't enforce activation limits.
- **Options considered**: Standing product administrators; one activation window for every role; task-specific roles with shorter, independently approved activation for the two most privileged roles.
- **Decision**: The AI council approves holders against the section 05 [admin task matrix](../05-security-compliance-responsible-ai/identity-baseline.md#admin-tasks). Use readers for inspection and Global Administrator only where Learn requires it. Separate spending policy creation from edits, registration from consent, and workflow setup from grants.
  - With PIM, make assignments eligible for 12 months. Require MFA and justification on activation. Limit activation to four hours, except Global Administrator and Privileged Role Administrator: one hour with independent approval from `<pim-approvers>`. Activate Purview DLP access through group membership. Review access quarterly.
  - Without PIM, review named active non-Global Administrator assignments manually each quarter. Block routine Global Administrator work until licensed, including enabling the consent workflow and granting Microsoft Graph application permissions in it. Reserve both emergency accounts for recovery.
- **Consequences**: Some changes require multiple operators. Approval delays and licensing gaps can postpone work; neither manual review nor an emergency account substitutes for activation.
- **Affects**: 05-security-compliance-responsible-ai (D-05-06, D-05-25, D-05-26), 12-appendix (engineering projects)
- **Sources**: [S-064], [S-084], [S-095], [S-101], [S-591], [S-635], [S-638], [S-639], [S-640], [S-641], [S-642], [S-643], [S-644], [S-649]

## DR-153 – Teams meeting and calling policies for Copilot

- **Status**: accepted
- **Date**: 2026-12-24
- **Context**: Teams policies decide whether Copilot works in meetings, events and calls, and what is kept afterwards. Microsoft's default for meetings requires a saved transcript [S-633], which is a privacy and works council decision that had no owner or recommended value.
- **Options considered**: Keep Microsoft's defaults for everyone; publish one Global policy for everyone; set one value per setting for three populations. For the order: Global first, as Microsoft recommends [S-687], or both groups first. For Facilitator: start at Controlled pilot for everyone, or as a scoped pilot at Foundation. For records: a shorter expiry for the stricter groups, or no expiry.
- **Decision**: Section 05 owns the [Teams policy baseline](../05-security-compliance-responsible-ai/teams-meeting-policy-baseline.md), with one value per setting for the general workforce, works council or regulated regions, and sensitive roles. The AI council approves deviations.
  - **Copilot and transcripts**: general workforce meetings save a transcript by default once transcription starts. Regulated regions default to *Only during the meeting* and don't record. Sensitive roles have no transcription, recording or Facilitator, and a locked template applies to their meetings. Recap is for transcribed meetings only.
  - **Regulated regions group**: every user, licensed or not, in a country or region where works council consultation is required or where legal and privacy teams call for the stricter values, plus every user in a regulated business unit. An unlicensed user can organize a meeting that others use Copilot in. A group of only the users whose works council objects was rejected, because settings would differ between colleagues.
  - **Expiry**: recordings, transcripts and AI summaries expire after 120 days in all three meeting policies. A works council agreement or a retention rule can change that.
  - **Order**: assign and confirm both groups, then change Global. Group assignments can take 24 hours or more [S-688]; with Global first, the stricter groups would run on the general workforce values until then.
  - **Confirmation**: every group assignment shows *Completed* in the Activity log, then one test user per group is looked up. If the log doesn't list an assignment, every member is looked up.
  - **Organizer without transcription**: the baseline takes it that nobody can then start a transcript [S-678]. Another Learn page suggests a participant can [S-633], so a test meeting must confirm it before the first wave.
  - **Facilitator at Foundation**: a scoped pilot for named AI council and program team members with Copilot licenses, once the Controlled pilot controls are in place for them.
  - **Voice and face enrollment**: not set here. It is biometric data in a separate policy, allowed by default with user opt-in [S-701], and needs its own decision.
- **Consequences**: A meeting takes its organizer's values, so people from the stricter groups are covered by the general workforce values in meetings that others organize; participant agreement is On everywhere for that reason. The locked template needs Teams Premium for each organizer who uses it. Two groups need continuous membership checks, and the first wave waits until both are confirmed. Until Microsoft's new recap controls reach the tenant, recap is Off for the two stricter groups. The policies bind our own people only: an external participant's organization can still make a compliance recording [S-677], and a person in a trusted organization can still record a 1:1 call [S-704].
- **Affects**: 05-security-compliance-responsible-ai (D-05-27, D-05-28), 07-adoption-change, 12-appendix
- **Sources**: [S-571], [S-633], [S-677], [S-678], [S-679], [S-680], [S-683], [S-685], [S-686], [S-687], [S-688], [S-689], [S-701], [S-704]
