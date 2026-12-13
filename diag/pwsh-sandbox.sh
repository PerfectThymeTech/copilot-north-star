#!/usr/bin/env bash
# Throwaway diagnostics: is the agent container's task limit (pids.max counts
# threads) close enough that pwsh can't start its threads?
set +e
cg=/sys/fs/cgroup
echo "== pids: current=$(cat $cg/pids.current 2>&1) max=$(cat $cg/pids.max 2>&1) peak=$(cat $cg/pids.peak 2>&1)"
echo "== threads by process (top 8)"; ps -eo nlwp=,comm= --sort=-nlwp 2>&1 | head -8
echo "== probe with the current headroom"; pwsh -NoProfile -NonInteractive -File diag/pwsh-probe.ps1 2>&1 | head -4
for free in 40 20 10 5; do
  cur=$(cat $cg/pids.current); max=$(cat $cg/pids.max); n=$((max - cur - free))
  pids=(); for i in $(seq 1 $n); do sleep 120 & pids+=($!); done
  echo "== probe with about $free free task slots (current=$(cat $cg/pids.current))"
  pwsh -NoProfile -NonInteractive -File diag/pwsh-probe.ps1 2>&1 | head -4
  kill "${pids[@]}" 2>/dev/null; wait "${pids[@]}" 2>/dev/null
done
echo "== pids after: current=$(cat $cg/pids.current) peak=$(cat $cg/pids.peak 2>&1)"
echo "== done"