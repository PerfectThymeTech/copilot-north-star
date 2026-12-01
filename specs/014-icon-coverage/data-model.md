# Data Model: Icon Coverage

**Date**: 2026-11-30 | **Spec**: [spec.md](./spec.md) | **Research**: [research.md](./research.md)

The feature has no runtime data. These entities describe the documentation artifacts and the session map used to build them, and the rules the validator and reviewers check.

## Entities

### Diagram node (in a product-specific `.drawio.svg`)

| Field | Description |
|---|---|
| diagram | The `.drawio.svg` file, defined on a section page with **Tier**: product-specific |
| caption | The cell's value, shown beneath the node; may be empty (29 icon nodes on 2026-11-30) |
| inside name | Italic text inside a chip or placeholder (19 on 2026-11-30); empty otherwise |
| name | The inside name if present, else the caption, with line breaks and repeated spaces collapsed; compared case-insensitively |
| form | `placeholder`, `icon node`, or `icon chip` (see below) |
| icons | The ordered list of embedded icons (0 for a placeholder, 1 to 3 otherwise) |
| fingerprint | The SHA-256 of each icon's embedded base64 data, as an ordered tuple for the node |

Forms:

| Form | Look | draw.io structure |
|---|---|---|
| placeholder | White dashed box, 48 px tall, caption beneath; may hold an inside name | One cell with `dashed=1;fillColor=#ffffff;strokeColor=#605e5c;verticalLabelPosition=bottom`, plus a text cell (`fontStyle=2`) for an inside name |
| icon node | 48 px icons, caption beneath | One `shape=image` cell with the caption, or a transparent container with the caption and 2–3 image cells |
| icon chip | The placeholder's box with a solid border, 32 px icons at the left, the inside name to their right, caption beneath | A solid-bordered container with the caption, image cells, and one italic text cell for the inside name |

**State transitions** in this feature:
- placeholder without an inside name → icon node;
- placeholder with an inside name → icon chip;
- icon node whose icon differs from the register → icon node with the register's icon.

A placeholder may remain only if its name is on the exception list.

### Icon register row (`docs/12-appendix/icon-register.md`, "Register" table)

| Column | Rule |
|---|---|
| No. | Sequential integer from 1, matching the icon sheet |
| Product, feature, or concept type | Unique; named rows use the product's or feature's official name |
| Label variants | Named rows: every name mapped to the row, separated by semicolons. Concept types: up to six example names, prefixed "e.g." |
| Icon file | The icon's file name as published, for example `people_team_48_color.svg` or `logo_copilot.svg` |
| Source | One source id from the source register, for example [S-002] or [S-559] |
| Kind | One of: official icon set, logo exception, family logo, Microsoft 365 glyph, Fluent UI System Icons glyph, third-party logo |

Rules:
- Each row has exactly one icon (SC-002).
- No two rows use the same glyph identity, unless every row sharing it except at most one has the kind "family logo". The glyph identity is the icon file name normalized as [validator-icon-checks.md](./contracts/validator-icon-checks.md#glyph-identity) defines, so the same glyph in another size, style, or color counts as the same icon. The Copilot logo is shared by Microsoft 365 Copilot (logo exception) and its family-logo rows (FR-004, FR-012).
- Every name in every product-specific diagram maps to one row: as a listed variant, or by the type of a concept type.
- Every third-party logo row has an attribution in the page's trademark section.

### Exception list entry (same page, "Exceptions" table)

| Column | Rule |
|---|---|
| Name | The placeholder's name exactly as the diagram shows it |
| Diagrams | The diagram file names that keep the placeholder |
| Reason | "Out of scope (FR-010)" or "No fitting icon under FR-003", with a short explanation |

The table may have no rows (expected on completion: none of the 308 placeholders is out of scope). It must stay at or below 5% of the 308 placeholders (FR-002).

### Logo exception (DR-142 table)

| Column | Rule |
|---|---|
| Product or vendor | As named in the register |
| Logo source | A source id: S-558 for the Copilot logo, and the new ids for the Exchange and OpenAI logos |
| Kind | logo exception, family logo, or third-party logo (the register's kinds) |
| Owner | Repository maintainer |

Shared fields:
- expiry 2027-11-30;
- re-checked at each quarterly compliance review;
- replaced when an official icon is published.

DR-140 keeps the README banner's Copilot logo; the diagrams use the same file under DR-142.

### Source (source register rows added by this feature)

| Id | Title (draft) | Used in |
|---|---|---|
| S-559 | Fluent UI System Icons | 01–11 (icons), 12 (icon register) |
| S-560 | Exchange logo (Microsoft Learn) | 01–11 (icons), 12 (icon register); only if the register has an Exchange row |
| S-561 | OpenAI brand guidelines and logos | 01–11 (icons), 12 (icon register) |
| S-562 | SpaceX Super Intelligence (SpaceXSI) brand guidelines | 12 (icon register), decision log |
| S-563 | Anthropic trademark guidelines | 12 (icon register), decision log |
| S-564 | GitHub logo guidelines | 12 (icon register), decision log |
| S-565 | Microsoft trademarks | 12 (icon register), decision log |

Ids stay sequential; if S-560 isn't needed, the later ids move down by one.

### Concept type (initial list; refined while building the register)

Concept types and their glyphs:
- person or role;
- group or committee;
- document or record;
- report or dashboard;
- policy or setting;
- process step or stage;
- approval or decision;
- request or ticket;
- communication;
- training;
- license or cost;
- data store;
- agent;
- extension or connector;
- MCP server;
- alert or incident;
- organization-built or vendor-hosted system;
- AI model provider (including Anthropic);
- source repository (including GitHub);
- cloud or tenant;
- device.

Each type has one glyph, unique across the register. A type is split where one glyph would merge two things a diagram shows side by side.

## Relationships

- A diagram node maps to one register row, or, for multi-icon nodes, to up to three rows in label order.
- A register row maps to one icon file and one source; logo rows also map to one DR-142 table row.
- A placeholder that stays maps to one exception list entry.
- The icon sheet shows every register row once, by number.

## Volumes (2026-11-30)

| Item | Count |
|---|---|
| Product-specific diagrams | 97, all built by `gen_reference.py` |
| Icon nodes | 877 (29 without a caption), using 117 distinct icon references |
| Placeholders | 308 (289 empty, 19 with an inside name) in 82 diagrams |
| Distinct node names | 847 |
| Names that differ in icon across diagrams | 28 |
| Expected register rows | about 100–150 |
