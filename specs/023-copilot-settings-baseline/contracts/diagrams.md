# Contract: Diagrams

Both diagrams sit under `## Diagrams` on the register page, are listed once in `docs/12-appendix/diagram-index.md`, and follow the settings map from clarify (FR-012).

## Shared settings map

- **Left**: five boundary groups: User access, Data access, Copilot actions, Other settings, and Copilot app. Each lists its settings by their register names (shortened only where the diagram index description gives the full name).
- **Right**: the handoff services: Microsoft 365 Apps admin center (Cloud Policy), Teams admin center, Edge management service, Microsoft Purview, Viva (People Skills), Billing & usage, Power Platform admin center, Microsoft Security Copilot portal, Search & intelligence, and Windows policy or Microsoft Intune.
- **Edges**: from each Linked elsewhere setting, and from each setting configured in another service, to that service.
- **Value class**: every setting carries a marker shape and a text tag from the data model (On, Scoped, Off until evaluated, Off, Fixed, Linked), never color alone.

## D-05-21 – Copilot settings map (generic)

- **Tier**: generic, inline Mermaid `flowchart LR`.
- Neutral labels: settings by register name, services by function ("Office app policy service", "Meetings admin", "Browser management", "Compliance portal", "Employee experience admin", "Billing", "Low-code admin", "Security AI portal", "Search admin", "Device management").
- Node shapes per class: `[ ]` On, `( )` Scoped, `{{ }}` Off until evaluated, `> ]` Off (decided), `([ ])` Fixed, `[/ /]` Linked.
- Legend, caption ("Supports deciding which Copilot settings to set, scope, keep off until evaluated, or leave to another home"), description, sources.

## D-05-22 – Copilot settings in Microsoft products (product-specific)

- **Tier**: product-specific, `docs/05-security-compliance-responsible-ai/diagrams/copilot-settings-baseline.drawio.svg`, uncompressed XML, embedded as an image with alt text.
- Reference style: titled boundary boxes and numbered markers that match a **Steps** list:
  1. The AI Administrator opens Copilot > Settings in the Microsoft 365 admin center.
  2. User access settings set who gets Frontier, purchases, pins, and the Admin agent.
  3. Data access settings decide which data sources and providers Copilot uses.
  4. Copilot actions settings decide image generation, Vision, and package uploads.
  5. Other settings hold the custom dictionary and diagnostics logs.
  6. Copilot app controls hand off to Cloud Policy in the Microsoft 365 Apps admin center.
  7. Linked settings hand off to their owning services and North Star homes.
- Every product and service shows its icon-register icon unmodified with its label beside it; new rows are added to the icon register first (research R7).
- Legend (boundary boxes, markers, value class shapes, icon sources), caption, description, sources.
