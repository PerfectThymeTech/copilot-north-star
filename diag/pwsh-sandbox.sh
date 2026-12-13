#!/usr/bin/env bash
# Throwaway diagnostics: run the validator as triage does; if it fails, find out why.
set +e
echo "cpu: $(grep -m1 'model name' /proc/cpuinfo | cut -d: -f2) x$(nproc) kernel=$(uname -r)"
echo "== mountinfo (mount point, root, fstype, source)"; awk '{for(i=7;i<=NF;i++) if($i=="-") break; print $5, $4, $(i+1), $(i+2)}' /proc/self/mountinfo | head -60
out=$(pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1 2>&1); rc=$?
echo "validator: exit=$rc"; echo "$out" | tail -2
echo "== probe"; pwsh -NoProfile -NonInteractive -File diag/pwsh-probe.ps1 2>&1 | head -12
if [ $rc -ne 0 ]; then
  m=/opt/microsoft/powershell/7/Modules/Microsoft.PowerShell.Management/Microsoft.PowerShell.Management.psd1
  echo "== workaround: import Management, create / drive, run validator"
  pwsh -NoProfile -NonInteractive -Command "Import-Module '$m'; & ./diag/pwsh-fix.ps1 -Root '$PWD'" 2>&1 | head -3
  pwsh -NoProfile -NonInteractive -Command "Import-Module '$m'; & '$PWD/diag/pwsh-fix.ps1' -Root '$PWD'" > /tmp/fix.out 2>&1; echo "workaround (absolute script path): exit=$?"; head -3 /tmp/fix.out; tail -2 /tmp/fix.out
fi
echo "== done"