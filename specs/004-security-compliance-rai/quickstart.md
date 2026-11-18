# Quickstart: Validate the Security, Compliance, and Responsible AI Guidance

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md)

## Prerequisites

- PowerShell 7 or later
- Local official icon sets in `docs/assets/icons/` (ignored by Git)
- draw.io VS Code extension for editing diagrams

## 1. Automated checks

```powershell
pwsh -File tools/validate-docs.ps1
```

Expected: 0 failures and 0 warnings. Pages above 900 words appear only as accepted NOTEs with a justification ([contracts/security-page.md](./contracts/security-page.md)). In particular:

- all ten pages in `docs/05-security-compliance-responsible-ai/` pass the section-page contract;
- each page has a generic and a reference-style product-specific diagram with a Steps list;
- D-05-01 to D-05-20 are each listed once in the diagram index;
- every cited source id exists in the register and every register source is cited;
- `git ls-files docs/assets` prints nothing.

## 2. Reader tests

1. **SC-008**: from `docs/05-security-compliance-responsible-ai/index.md`, find the right page for: which controls must be on before the pilot; how do we fix oversharing; which admin role manages agents; what do we do if an agent is compromised; what does a High-tier use case need for responsible AI. Target: under 5 minutes.
2. **SC-001**: produce a pilot readiness baseline (controls with minimum tier Low, enforcing capability, owner, status) for a sample tenant in under 60 minutes.
3. **SC-002**: for these ten controls, find layer, enforcing capability, owner role, and minimum tier (10 of 10):
   1. multifactor authentication plus compliant device for Copilot and Cowork;
   2. user consent limited to verified publishers;
   3. default sensitivity label and auto-labeling;
   4. DLP for prompts with sensitive information and for labeled files;
   5. oversharing assessment before each wave;
   6. audit of Copilot and Cowork interactions;
   7. retention for Copilot experiences;
   8. blocking an unapproved plugin or MCP server;
   9. Insider Risk Management risky AI usage policy;
   10. Cowork access limited to the users in a spending policy that selects Cowork.
4. **SC-003**: for these eight threats, name the preventive control, detection capability, and containment (7 of 8):
   1. prompt injection hidden in a shared document or web page;
   2. jailbreak attempt by a user;
   3. Cowork sends sensitive data to an external recipient;
   4. an overshared site exposes confidential files through Copilot answers;
   5. a departing employee uses Copilot to collect sensitive data;
   6. an ownerless or compromised agent keeps acting;
   7. a plugin connects to a malicious MCP server;
   8. a user pastes confidential data into a consumer AI app.
5. **SC-010**: for a Critical incident (an agent sends sensitive data externally), list containment actions achievable within 4 hours using documented controls (block the agent or plugin, remove the user from every spending policy that selects Cowork, revoke sessions) and the evidence to collect (audit `CopilotInteraction`, activity explorer, eDiscovery).
6. **SC-012**: apply the wave closure criterion to the worked example on the oversharing page and reach the same decision.
7. **SC-005**: complete a full responsible AI impact assessment outline for a High-tier Cowork scenario (for example sending customer correspondence on behalf of a team) in under 30 minutes.
8. **SC-004**: confirm the Cowork gap table lists data classification and Compliance Manager not supported, no Apps and agents dashboard or AI observability, labels with user-defined permissions not inherited, no label above 50 MB, and DLP external email blocking not supported, each with status, date, and compensating control.

## 3. Cross-section checks

1. Section 10 stage table: every stage's exit criteria contain a "Security evidence:" clause (SC-011); if the page exceeds 900 words, it carries a `length-justification`.
2. Section 09: SEC-L and SEC-O definitions cover the measures the security pages use; no new KPI ids.
3. Section 04: no "control configuration detail" deferred entry without a pointer to section 05; the DSPM custom assessment statement no longer says preview.
4. Section 03: the regulated business unit deferred entry points to `../05-security-compliance-responsible-ai/control-baseline.md`.
5. Section 08: the network, proxy, and identity runbooks entry points to 08-integration-workflows; no deferred entry is orphaned (SC-009).

## 4. Diagrams

1. Render the Mermaid diagrams. Open each `.drawio.svg` in draw.io without the local icon folder.
2. Check that numbered markers match the Steps list, labels do not overlap, and diagrams read in grayscale.
3. Confirm only official icons are used, legends list only the icons and gaps shown, no Copilot Studio icon appears, and Purview and Defender XDR use labeled neutral shapes.

## 5. Sources

Spot-check five security claims against Microsoft Learn and record the result in the pull request (SC-006). Suggested: DLP for Cowork external email, Cowork Purview matrix, Anthropic EU Data Boundary status, Cowork browsing default, Audit (Premium) retention.
