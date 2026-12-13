#!/usr/bin/env bash
# Throwaway diagnostics: the shell context the agent's shell tool gives pwsh.
set +e
echo "== id, cwd"; id; echo "PWD=$PWD cwd=$(readlink /proc/self/cwd)"
echo "== proc status"; grep -E '^(Uid|Gid|NoNewPrivs|Seccomp|CapEff|CapBnd|Threads)' /proc/self/status
echo "== ulimit"; ulimit -a 2>&1 | tr -s ' '
echo "== parents"; p=$$; for n in 1 2 3 4; do p=$(awk '{print $4}' /proc/$p/stat 2>/dev/null); [ -z "$p" ] && break; echo "ppid=$p: $(tr '\0' ' ' < /proc/$p/cmdline 2>/dev/null | cut -c1-200)"; done
echo "== env (safe values; others as sha256 prefix)"
env | sort | while IFS= read -r line; do k=${line%%=*}; v=${line#*=}; case "$k" in PATH|HOME|PWD|OLDPWD|SHELL|USER|LANG|LC_*|TERM|TMPDIR|XDG_*|PS*|POWERSHELL*|DOTNET*|LD_*|COLUMNS|LINES|SHLVL|PAGER|GIT_PAGER|NO_COLOR|FORCE_COLOR|CI|_) echo "$k=$v";; *) echo "$k=#$(printf '%s' "$v" | sha256sum | cut -c1-8) len=${#v}";; esac; done
echo "== pwsh discovery"; pwsh -NoProfile -NonInteractive -Command 'try { (Get-Command Split-Path -ErrorAction Stop).Source } catch { "ERR: $($_.Exception.Message)" }; "listAvailable=" + @(Get-Module -ListAvailable).Count; "PSModulePath=$env:PSModulePath"; "PWD=$PWD"; "drives=" + ((Get-PSDrive -PSProvider FileSystem -ErrorAction SilentlyContinue | ForEach-Object { "$($_.Name)>$($_.Root)>$($_.CurrentLocation)" }) -join ";")' 2>&1 | head -12
echo "== validator"; pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1 2>&1 | tail -3
echo "== validator, stdin from /dev/null"; pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1 < /dev/null 2>&1 | tail -3
echo "== validator, TERM=dumb"; TERM=dumb pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1 2>&1 | tail -3
echo "== done"