# Contract: README Page

Applies to the repository's root `README.md`, the landing page on the repository home. It isn't a section page: no front matter, no ten required headings, no References block. `docs/README.md` stays the documentation entry point and is unchanged.

## Order (FR-002)

1. Banner image (FR-004).
2. `# Microsoft 365 Copilot and Cowork North Star`.
3. Overview: the purpose sentence, then the vision sentence (FR-006), in one paragraph.
4. Entry link to `docs/README.md`, bold, before the first `##` heading (FR-012, SC-002).
5. `## Strategic objectives`: one line of five short labels (FR-007).
6. `## Scope`: the scope sentence and one link (FR-008).
7. `## Target architecture`: two sentences naming the seven components (FR-009, FR-010), D-02-17 (FR-011), one caption line linking D-02-17's block, the generic D-02-01, and the source register.
8. `## Get started`: links to where each role starts, all sections, the documentation home, contributing, and the license (FR-012 to FR-014), then the trademark line (FR-018).

## Draft text

The wording MAY be refined within the budget of [research R1](../research.md#r1-readme-structure-wording-and-word-budget-fr-002-fr-003-fr-006-to-fr-014). The sentences and names marked *exact* MUST stay identical to their source, because the validator compares them.

```markdown
![Banner: the Copilot logo with the title Microsoft 365 Copilot and Cowork North Star and the tagline From assisted work to delegated work.](docs/images/north-star-banner.svg)

# Microsoft 365 Copilot and Cowork North Star

A general North Star architecture and adoption plan for Microsoft 365 Copilot and Copilot Cowork in an enterprise. From assisted work to delegated work: one trusted Copilot and Cowork platform that every employee uses, every leader can measure, and the organization keeps current.

**[Start reading the documentation →](docs/README.md)**

## Strategic objectives

[Better everyday work](docs/01-vision-and-scope/index.md#strategic-objectives "Better everyday work for every employee") · [Work delegated safely](docs/01-vision-and-scope/index.md#strategic-objectives "More work delegated safely to Cowork and agents") · [Trusted and compliant AI](docs/01-vision-and-scope/index.md#strategic-objectives "Trusted and compliant AI on the organization's data") · [Value proven, cost controlled](docs/01-vision-and-scope/index.md#strategic-objectives "Value proven and cost controlled") · [Built once, reused, kept current](docs/01-vision-and-scope/index.md#strategic-objectives "Capabilities built once, reused, and kept current")

## Scope

Microsoft 365 Copilot, Copilot Chat, and Copilot Cowork are in scope; Copilot Studio is out; the commercial cloud and one production tenant are assumed. [Boundaries and caveats](docs/01-vision-and-scope/index.md#scope-and-boundaries)

## Target architecture

Users and personas reach two experiences, the Microsoft 365 Copilot experience and the Copilot Cowork experience, which run on a shared Extensibility plane and Data and action plane under one Control plane and one Observability component. The platform grows through five evidence-gated maturity stages.

![North Star enterprise architecture: the seven components with their Microsoft products and official icons, the eleven sections around them, and the five maturity stages.](docs/02-target-architecture/diagrams/enterprise-architecture.drawio.svg)

*D-02-17 North Star enterprise architecture: [full diagram, legend, and steps](docs/02-target-architecture/index.md#d-02-17--north-star-enterprise-architecture); generic view: [D-02-01](docs/02-target-architecture/index.md#d-02-01--platform-at-a-glance); product facts are cited in the linked sections, with verification dates in the [source register](docs/12-appendix/source-register.md).*

## Get started

[Where each role starts](docs/01-vision-and-scope/index.md#who-benefits-and-where-to-start) · [All sections](docs/README.md#sections) · [Documentation home](docs/README.md) · [Contributing](docs/contributing.md) · [MIT License](LICENSE)

*Microsoft, Microsoft 365, Copilot, and the Copilot logo are trademarks of the Microsoft group of companies. This project isn't affiliated with or endorsed by Microsoft.*
```

## Exact text and its sources

| Item | Source | Rule |
|---|---|---|
| Purpose sentence | First sentence of `docs/README.md` | Word for word (FR-006) |
| Vision sentence | First sentence of the section 01 Summary | *Exact*; checked by the validator (FR-006, FR-016) |
| Objective labels | Node labels of D-01-01 in section 01, without the numbers | Word for word (FR-007) |
| Objective link titles | The five names in the section 01 Summary's objectives sentence | *Exact*, first letter capitalized; checked by the validator (FR-007, FR-016) |
| Scope sentence | Last sentence of the section 01 Summary | *Exact*; checked by the validator (FR-008, FR-016) |
| Component names | Glossary "Architecture components" | Word for word (FR-010) |
| Architecture summary | Section 02 Summary | Consistent in meaning (FR-009) |
| Caption | Section 02 diagram blocks D-02-17 and D-02-01; source register | Names the diagrams as in the diagram index; states only where facts are cited and verified (FR-011, FR-015) |
| Entry and closing link texts | Target pages' titles and headings | Describe the target; no claims (FR-012 to FR-014) |
| Trademark line | Research R6 | Word for word (FR-018) |

## Rules

- **Links**: relative paths from the repository root; anchors as in [research R2](../research.md#r2-link-targets-and-anchors-fr-007-fr-008-fr-011-fr-013). Link titles are used only on the five objective labels.
- **Images**: two, the banner and D-02-17, each with alt text of 30 words or fewer; no other images or badges.
- **Single homes** (FR-015): nothing beyond the overview, objectives, scope, architecture summary, and the trademark line; no product claims, status, prices, or numbers.
- **Length** (FR-003): at most 200 counted words, by the algorithm in [validator-readme-checks.md](./validator-readme-checks.md#word-count).
- **Confidentiality**: no customer data, tenant identifiers, personal data, or secrets.
