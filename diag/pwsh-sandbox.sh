#!/usr/bin/env bash
# Throwaway diagnostics: does pwsh fail intermittently in this shell?
set +e
echo "== cache files (names, sizes, times)"; ls -la --time-style=+%T "$HOME/.cache/powershell" "$HOME/.local/share/powershell" 2>&1 | head -20
echo "== 20 sequential probes"; f=0; for i in $(seq 1 20); do out=$(pwsh -NoProfile -NonInteractive -File diag/pwsh-probe.ps1 2>&1); [ "$out" = OK ] || { f=$((f+1)); echo "run $i:"; echo "$out"; }; done; echo "sequential failures: $f/20"
echo "== 8 concurrent probes"; for i in $(seq 1 8); do pwsh -NoProfile -NonInteractive -File diag/pwsh-probe.ps1 > "/tmp/probe.$i" 2>&1 & done; wait; f=0; for i in $(seq 1 8); do [ "$(cat /tmp/probe.$i)" = OK ] || { f=$((f+1)); echo "run $i:"; cat "/tmp/probe.$i"; }; done; echo "concurrent failures: $f/8"
echo "== cache files after"; ls -la --time-style=+%T "$HOME/.cache/powershell" 2>&1 | head -10
echo "== done"