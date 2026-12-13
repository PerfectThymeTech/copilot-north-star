#!/usr/bin/env bash
# Throwaway diagnostics: PowerShell's drive table when the validator fails.
set +e
echo "cpu: $(grep -m1 'model name' /proc/cpuinfo | cut -d: -f2)"
pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1 > /tmp/val.out 2>&1; echo "validator: exit=$?"; tail -1 /tmp/val.out
echo "== probe"; pwsh -NoProfile -NonInteractive -File diag/pwsh-probe.ps1 2>&1 | head -40
echo "== mount points that aren't plain absolute paths"; awk '{print $5}' /proc/self/mountinfo | grep -v '^/[^ ]*$' | head; echo "(end)"
echo "== done"