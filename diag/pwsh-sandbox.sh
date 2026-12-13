#!/usr/bin/env bash
# Throwaway diagnostics: run the validator as triage does; if it fails, bisect.
set +e
echo "cpu: $(grep -m1 'model name' /proc/cpuinfo | cut -d: -f2) x$(nproc) avx512f=$(grep -m1 -o avx512f /proc/cpuinfo)"
out=$(pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1 2>&1); rc=$?
echo "validator: exit=$rc"; echo "$out" | tail -3
if [ $rc -eq 0 ]; then echo "== passed; nothing to bisect"; exit 0; fi
v() { label="$1"; shift; printf '%-26s ' "$label:"; "$@" pwsh -NoProfile -NonInteractive -File diag/pwsh-probe.ps1 2>&1 | head -1; }
echo "== probe in this state"; pwsh -NoProfile -NonInteractive -File diag/pwsh-probe.ps1 2>&1 | head -8
v "again" env
v "without LD_PRELOAD" env -u LD_PRELOAD
v "clean env" env -i HOME="$HOME" PATH="$PATH"
v "AVX-512 off" env DOTNET_EnableAVX512F=0
v "AVX2 and up off" env DOTNET_EnableAVX2=0
v "tiered compilation off" env DOTNET_TieredCompilation=0
v "invariant globalization" env DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1
for s in "env -u LD_PRELOAD" "env -i HOME=$HOME PATH=$PATH" "env DOTNET_EnableAVX512F=0"; do echo "validator with [$s]: exit=$($s pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1 >/dev/null 2>&1; echo $?)"; done
echo "== done"