#!/usr/bin/env bash
# Runs the documentation validator (tools/validate-docs.ps1) with a minimal,
# fixed environment, so an agent's shell can't break PowerShell's startup.
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
exec env -i HOME="${HOME:-/tmp}" PATH="${PATH:-/usr/bin:/bin}" LANG=C.UTF-8 \
  pwsh -NoProfile -NonInteractive -File "$root/tools/validate-docs.ps1" -Root "$root" "$@"