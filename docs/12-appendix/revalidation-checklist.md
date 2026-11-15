# Revalidation checklist

Re-verify these items before each design authority review or release of this documentation. Product names, licensing, and capabilities change quickly, so the sources listed first are the most likely to have drifted.

**Information currency**: This documentation is based on official Microsoft documentation retrieved on the dates in the [source register](./source-register.md). Treat anything older than the latest Copilot or Cowork release it describes as stale until revalidated.

## Before each review

- [ ] Product Terms and the licensing guide: confirm current entitlement names and prerequisites (for example older "add-on" wording versus newer wording) against Product Terms rather than architecture documentation alone.
- [ ] Cowork access and credit policy behavior: confirm how usage-based billing, spending policies, and access interact, and whether defaults have changed.
- [ ] Purview support matrix for Cowork: confirm which Purview capabilities support Cowork interactions and where gaps remain.
- [ ] Plugin manifest and tooling versions and authentication options: confirm supported packaging, tooling, and authentication for skills, plugins, and connectors.
- [ ] Microsoft Agent 365 availability and licensing: confirm status, availability, and licensing, and update the labels in the governance section.
- [ ] Preview-to-GA transitions: change any `preview` or `limited` status that has moved, and update the verification date.
- [ ] Regional and cloud limitations: confirm limitations for government and sovereign clouds remain accurately flagged as caveats (commercial cloud is assumed).
- [ ] Icon sets: confirm the download locations, terms, and any new icons for products that previously had none; update the gap notes in the source register.

## Licensing and cost items

Pages to update: [Licensing and cost](../03-licensing-and-cost/index.md) and its subpages.

- [ ] License options and prerequisites: eligible plan families, Microsoft 365 E7 contents, Microsoft Copilot Business user cap, and license naming [S-061], [S-069], [S-070].
- [ ] Services billed in Copilot Credits and the Auto-apply new services default [S-062].
- [ ] Spending policy rules: minimum per-user limit, overlap order, asynchronous enforcement, and whether a license is required alongside the policy for Cowork [S-063], [S-045], [S-075].
- [ ] Funding options and consumption order (capacity packs, pre-purchase plan, pay-as-you-go) and how the pre-purchase plan is bought [S-064], [S-074].
- [ ] Copilot pay-as-you-go services and preview status (Copilot Chat, SharePoint agents, Retrieval API) [S-066].
- [ ] Report availability and fields: Copilot usage report last activity date and period views; cost management dashboard views and refresh [S-182], [S-065].
- [ ] Microsoft Agent 365 licensing (stand-alone or with Microsoft 365 E7) [S-081].
- [ ] Copilot Credit Estimator link and official icon availability for Microsoft 365 Copilot and Copilot Cowork [S-071], [S-073].

## How to revalidate

1. Open the [source register](./source-register.md) and re-check sources in the order above.
2. Update the Retrieved date and Status of each source you re-check.
3. Update affected section pages, including their Known limitations and status blocks and `last-reviewed` dates.
4. Record any divergence from earlier statements as a decision record in the [decision log](./decision-log.md).
5. Run `pwsh -File tools/validate-docs.ps1`.
