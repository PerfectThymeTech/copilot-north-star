#!/usr/bin/env bash
# Throwaway diagnostics: why pwsh can't run tools/validate-docs.ps1 in the gh-aw sandbox.
set +e
echo "== id, HOME, cwd"; id; echo "HOME=$HOME"; echo "PWD=$PWD"; echo "pwd -P=$(pwd -P)"; echo "cwd link=$(readlink /proc/self/cwd)"
echo "== pwsh binary"; command -v pwsh; readlink -f "$(command -v pwsh)"; ls -ld /opt/microsoft/powershell/7 /opt/microsoft/powershell/7/Modules 2>&1
echo "== env names"; env | cut -d= -f1 | sort | tr '\n' ' '; echo
echo "== env values (PS, DOTNET, HOME, locale, XDG, TMP)"; env | grep -E '^(PS|POWERSHELL|DOTNET|HOME=|PWD=|OLDPWD=|TMPDIR=|XDG|LANG=|LC_|SHELL=|USER=|TERM=)' | sort
echo "== mounts (mountpoint root fstype)"; awk '{print $5" <- "$4" "$9}' /proc/self/mountinfo | grep -E '^/(home|opt|usr|tmp|host|proc|etc)?( |/)' | head -40
echo "== pwsh basics"; pwsh -NoProfile -NonInteractive -Command '"PSHOME=$PSHOME"; "PSModulePath=$env:PSModulePath"; "HOME=$HOME"; "PWD=$PWD"; "CurDir=$([IO.Directory]::GetCurrentDirectory())"; "Ver=$($PSVersionTable.PSVersion)"' 2>&1
echo "== modules"; pwsh -NoProfile -NonInteractive -Command 'Get-Module -ListAvailable Microsoft.PowerShell.* | ForEach-Object { "$($_.Name) $($_.ModuleBase)" }' 2>&1
echo "== autoload Split-Path"; pwsh -NoProfile -NonInteractive -Command 'Split-Path -Parent "/a/b/c"' 2>&1 | head -5
echo "== explicit import + drive"; pwsh -NoProfile -NonInteractive -Command 'Import-Module Microsoft.PowerShell.Management; Split-Path -Parent "/a/b/c"; Get-PSDrive -PSProvider FileSystem | ForEach-Object { "drive=[$($_.Name)] root=[$($_.Root)] cur=[$($_.CurrentLocation)]" }; "loc=$((Get-Location).Path)"; Get-ChildItem -LiteralPath "$PWD/docs" -Directory | Select-Object -First 2 | ForEach-Object FullName' 2>&1 | head -12
echo "== validator as is"; pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1 2>&1 | tail -4
echo "== validator, PSModulePath unset"; env -u PSModulePath pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1 2>&1 | tail -4
echo "== validator, clean env (HOME, PATH only)"; env -i HOME="$HOME" PATH="$PATH" pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1 2>&1 | tail -4
echo "== done"