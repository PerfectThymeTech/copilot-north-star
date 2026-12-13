#!/usr/bin/env pwsh
<#
.SYNOPSIS
  Runs tools/validate-docs.ps1 after repairing PowerShell's "/" drive if needed.
.DESCRIPTION
  In the gh-aw agent sandbox (a chroot), / isn't a mount point, and the order of
  the mounts .NET reports varies per run. In some runs PowerShell's "/" drive ends
  up with the root /sys and a drive:path separator, so absolute paths turn into
  "/:/..." and module autoload fails ("The term 'Split-Path' is not recognized").
  This script fixes that drive in place with engine APIs only (cmdlets may not
  load yet), then runs the validator. Where the drive is right, or on Windows, it
  changes nothing. Agentic workflows run:
    pwsh -NoProfile -File tooling/ci/run-validate-docs.ps1
#>
param([string]$Root = '')

if (-not $IsWindows) {
  $drive = try { $ExecutionContext.SessionState.Drive.Get('/') } catch { $null }
  if ($drive -and $drive.Provider.Name -eq 'FileSystem' -and ($drive.Root -ne '/' -or $drive.VolumeSeparatedByColon)) {
    [Console]::Error.WriteLine("run-validate-docs: repairing the / drive (root '$($drive.Root)', colon separator $($drive.VolumeSeparatedByColon))")
    # PowerShell sets these only for the drives it creates at startup; their setters aren't public.
    $type = [System.Management.Automation.PSDriveInfo]
    $type.GetProperty('Root').GetSetMethod($true).Invoke($drive, @('/'))
    $type.GetProperty('VolumeSeparatedByColon').GetSetMethod($true).Invoke($drive, @($false))
  }
}

if (-not $Root) { $Root = [IO.Path]::GetFullPath([IO.Path]::Combine($PSScriptRoot, '..', '..')) }
$null = $ExecutionContext.SessionState.Path.SetLocation($Root)
& ([IO.Path]::Combine($Root, 'tools', 'validate-docs.ps1')) -Root $Root
exit $LASTEXITCODE