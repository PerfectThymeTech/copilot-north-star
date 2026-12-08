#!/usr/bin/env python3
"""Fail if a GitHub Actions `uses:` reference isn't pinned to an immutable ref.

Allowed forms:
  owner/repo[/path]@<40-hex commit SHA> # vX.Y.Z   (the version comment is required)
  ./local/action                                    (same repository)
  docker://image@sha256:<64-hex digest>

A `uses` key is found in block style (`uses: ref`, `- uses: ref`) and in flow
style (`- {uses: ref, with: {...}}`), with a plain, single-quoted, or
double-quoted key and value. The reference must be on the same line as its
key; other forms (a value on the next line, block scalars, aliases, tags) are
reported as unsupported instead of being skipped. The version comment ends the
line.

Scans .github/workflows/*.yml|yaml (including the compiled agentic workflow
locks, *.lock.yml), the frontmatter of the agentic workflow sources
(.github/workflows/*.md, whose frontmatter can contain steps), and
.github/actions/**/action.yml|yaml.
Usage: check_action_pins.py [paths...]
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

# A `uses` key at the start of a line (block style, after indentation and an
# optional "- ") or after "{" or "," (flow style); the key may be quoted.
KEY_RE = re.compile(r"""(?:^[ \t]*(?:-[ \t]+)?|(?P<flow>[{,])[ \t]*)(?P<q>["']?)uses(?P=q)[ \t]*:(?=\s|$)""")
QUOTED_RE = re.compile(r""""([^"\\]*)"|'([^']*)'""")
PLAIN_BLOCK_RE = re.compile(r"[^\s#]+")
PLAIN_FLOW_RE = re.compile(r"[^\s#,{}\[\]]+")
COMMENT_RE = re.compile(r"(?:^|\s)(#.*)$")
SHA_RE = re.compile(r"^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+(?:/[^@\s]+)?@[0-9a-f]{40}$")
DOCKER_RE = re.compile(r"^docker://[^@\s]+@sha256:[0-9a-f]{64}$")
VERSION_COMMENT_RE = re.compile(r"^#\s*v?\d+(?:\.\d+)*\S*")
UNSUPPORTED = "unsupported `uses` form: put a plain or quoted reference on the same line as `uses:`"


def references(line: str) -> list[tuple[str | None, str]]:
    """Each `uses` value on the line, with the line's trailing comment. The value is
    None when it isn't a plain or quoted scalar on this line."""
    found = []
    for key in KEY_RE.finditer(line):
        rest = line[key.end():]
        start = key.end() + len(rest) - len(rest.lstrip(" \t"))
        quoted = QUOTED_RE.match(line, start)
        plain = (PLAIN_FLOW_RE if key.group("flow") else PLAIN_BLOCK_RE).match(line, start)
        if quoted:
            ref, end = quoted.group(1) if quoted.group(1) is not None else quoted.group(2), quoted.end()
        elif plain and line[start] not in "|>*&!'\"[{":
            ref, end = plain.group(0), plain.end()
        else:
            ref, end = None, start
        tail = line[end:]
        if ref is not None and not key.group("flow") and tail.strip() and not tail.lstrip().startswith("#"):
            ref = None
        comment = COMMENT_RE.search(tail)
        found.append((ref, comment.group(1).strip() if comment else ""))
    return found


def problems_in(text: str) -> list[tuple[int, str, str]]:
    found = []
    for lineno, line in enumerate(text.splitlines(), start=1):
        for ref, comment in references(line):
            if ref is None:
                found.append((lineno, line.strip(), UNSUPPORTED))
                continue
            if ref.startswith("./"):
                continue
            if DOCKER_RE.match(ref):
                continue
            if not SHA_RE.match(ref):
                found.append((lineno, ref, "pin to a full 40-character commit SHA"))
            elif not VERSION_COMMENT_RE.match(comment):
                found.append((lineno, ref, "add a trailing version comment, for example `# v1.2.3`"))
    return found


def yaml_text(path: Path, text: str) -> str:
    """The YAML to scan: the whole file, or the frontmatter of a Markdown workflow
    source (its body is the agent's prompt). Line numbers are kept."""
    if path.suffix != ".md":
        return text
    lines = text.splitlines()
    if not lines or lines[0].strip() != "---":
        return ""
    for index, line in enumerate(lines[1:], start=1):
        if line.strip() == "---":
            return "\n".join(lines[:index])
    return "\n".join(lines)


def default_files(root: Path) -> list[Path]:
    files = []
    for pattern in (".github/workflows/*.yml", ".github/workflows/*.yaml", ".github/workflows/*.md",
                    ".github/actions/**/action.yml", ".github/actions/**/action.yaml"):
        files.extend(sorted(root.glob(pattern)))
    return files


def main(argv: list[str]) -> int:
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8")
    files = [Path(p) for p in argv] or default_files(Path("."))
    failures = 0
    for path in files:
        for lineno, ref, hint in problems_in(yaml_text(path, path.read_text(encoding="utf-8"))):
            print(f"::error file={path.as_posix()},line={lineno}::{ref}: {hint}")
            failures += 1
    if failures:
        print(f"{failures} unpinned action reference(s). Resolve the SHA with: "
              "gh api repos/<owner>/<repo>/commits/<tag> --jq .sha")
        return 1
    print(f"OK: all action references in {len(files)} file(s) are pinned to commit SHAs.")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
