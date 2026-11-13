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

## How to revalidate

1. Open the [source register](./source-register.md) and re-check sources in the order above.
2. Update the Retrieved date and Status of each source you re-check.
3. Update affected section pages, including their Known limitations and status blocks and `last-reviewed` dates.
4. Record any divergence from earlier statements as a decision record in the [decision log](./decision-log.md).
5. Run `pwsh -File tools/validate-docs.ps1`.
