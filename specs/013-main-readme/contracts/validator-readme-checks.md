# Contract: Validator README Checks

A new block, "Root README", in `tools/validate-docs.ps1`, placed after the "Links, source ids, content safety (all pages)" block, which defines the `$guid` and `$secret` patterns, and before "Git hygiene" (FR-016). Every check adds a failure through the existing `Fail` function; none adds a warning. The script header's synopsis adds one line: "and the repository's root README (links, images, sync with section 01, glossary component names, at most 200 words; specs/013-main-readme)".

## Inputs

- `README.md` at `$Root`. Missing file: `FAIL: README.md is missing at the repository root`.
- The section 01 Summary: the paragraph between `## Summary` and the next `## ` heading in `docs/01-vision-and-scope/index.md`, with each Markdown link replaced by its text and whitespace collapsed. Its sentences are split after `.`, `!`, or `?` followed by whitespace:
  - **vision sentence**: the first sentence;
  - **objectives sentence**: the sentence containing `define success:`;
  - **scope sentence**: the last sentence.

  If the Summary or one of these sentences can't be found: `FAIL: README check: cannot read the <name> sentence from the section 01 Summary`.
- The glossary's component names: the existing `$components` list, read from the "Architecture components" table of `docs/12-appendix/glossary.md`.

## Checks

| Id | Rule | Failure message |
|---|---|---|
| R-LINK | Every Markdown link or image target in the README, matched by `\]\(([^)\s]+)(?:\s+"[^"]*")?\)` outside code fences, resolves to an existing file relative to the repository root; targets starting with `http:`, `https:`, `mailto:`, or `#` are skipped, and anything after `#` is ignored | `README.md:<line> broken link '<target>'` |
| R-SAFE | No GUID-like identifier and no secret pattern (the existing `$guid` and `$secret` patterns) | `README.md contains a GUID-like identifier (possible tenant or object id)` / `README.md contains a possible secret` |
| R-VISION | The README text, with runs of whitespace (including line breaks) collapsed to one space, contains the vision sentence verbatim | `README.md vision sentence differs from the section 01 Summary` |
| R-SCOPE | The README text, collapsed the same way, contains the scope sentence verbatim | `README.md scope sentence differs from the section 01 Summary` |
| R-OBJ | The README has exactly five link titles, matched by `\]\([^)\s]+\s+"([^"]+)"\)`; each title, with its first letter lowercased, occurs in the objectives sentence, and the five occur in the sentence's order | `README.md has <n> objective link titles; expected 5` / `README.md objective '<title>' doesn't match the section 01 Summary` / `README.md objectives are out of order` |
| R-COMP | Every name in `$components` occurs in the README text, collapsed as for R-VISION, exactly as written in the glossary (case-sensitive) | `README.md doesn't name the component '<name>'` |
| R-WORDS | At most 200 counted words (see Word count) | `README.md has <n> words (limit 200)` |

## Word count

Applied to the README text, in this order (FR-003):

1. Remove fenced code blocks and HTML comments.
2. Remove images: `!\[[^\]]*\]\([^)]*\)` (alt text and paths aren't counted).
3. Replace links `\[([^\]]*)\]\([^)]*\)` with their text (targets and titles aren't counted).
4. Remove every line containing `are trademarks of the Microsoft group of companies` (the trademark line).
5. Remove HTML tags.
6. Split on whitespace and count the tokens that contain at least one letter or digit (`[\p{L}\p{N}]`); separators such as `·`, `→`, `#`, `*`, and `|` aren't counted.

## Negative tests (SC-009)

Each test edits a copy of the working tree or a temporary change that's reverted afterward, runs the validator, and expects exactly the listed failure:

| Test | Edit | Expected failure |
|---|---|---|
| N1 | Change one word of the README's vision sentence | R-VISION |
| N2 | Change one word of the README's scope sentence | R-SCOPE |
| N3 | Change one word of one objective link title | R-OBJ |
| N4 | Add a 25-word paragraph to the README | R-WORDS |
| N5 | Point the banner image to a missing file | R-LINK |
| N6 | Replace "Observability" in the architecture summary with "Telemetry" | R-COMP |

After each revert, the validator passes again.
