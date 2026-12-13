#!/usr/bin/env pwsh
<#
.SYNOPSIS
  Runs tools/validate-docs.ps1 in an agentic workflow's sandbox.
.DESCRIPTION
  PowerShell names every mount on Linux "/" and builds its "/" drive from the first
  mount that .NET lists. In the gh-aw agent sandbox (a chroot), "/" itself isn't a
  mount point, and the mount order varies by runner. When a mount such as /sys comes
  first, the "/" drive is marked auto-mounted; PowerShell then finds no root
  directory for it, drops it, and re-creates it with a drive:path separator. Absolute
  paths turn into "/:/..." and module autoload fails ("The term 'Split-Path' is not
  recognized").

  This script repairs that drive with engine APIs only (cmdlets may not load yet),
  then runs the validator and returns its exit code. Where the drive is already
  right, or on Windows, it changes nothing. It fails if the validator doesn't run.
  Agentic workflows run it as:
    pwsh -NoProfile -File tooling/ci/run-validate-docs.ps1
#>
param([string]$Root = '')

$ErrorActionPreference = 'Stop'
try {
  if (-not $IsWindows) {
    $drive = $ExecutionContext.SessionState.Drive.Get('/')
    # PowerShell sets these only for the drives it creates itself; IsAutoMounted and the setters aren't public.
    $flags = [Reflection.BindingFlags]'Public, NonPublic, Instance'
    $type = [System.Management.Automation.PSDriveInfo]
    $autoMounted = $type.GetProperty('IsAutoMounted', $flags).GetValue($drive)
    if ($drive.Root -ne '/' -or $drive.VolumeSeparatedByColon -or $autoMounted) {
      [Console]::Error.WriteLine("run-validate-docs: repairing the / drive (root '$($drive.Root)', colon separator $($drive.VolumeSeparatedByColon), auto-mounted $autoMounted)")
      $type.GetProperty('Root', $flags).SetValue($drive, '/')
      $type.GetProperty('VolumeSeparatedByColon', $flags).SetValue($drive, $false)
      $type.GetProperty('IsAutoMounted', $flags).SetValue($drive, $false)
    }
  }

  if (-not $Root) { $Root = [IO.Path]::GetFullPath([IO.Path]::Combine($PSScriptRoot, '..', '..')) }
  $null = $ExecutionContext.SessionState.Path.SetLocation($Root)
  & ([IO.Path]::Combine($Root, 'tools', 'validate-docs.ps1')) -Root $Root
  $code = $LASTEXITCODE
  if ($null -eq $code) { throw 'tools/validate-docs.ps1 ended without an exit code' }
  exit $code
}
catch {
  [Console]::Error.WriteLine("run-validate-docs: $($_.Exception.Message)")
  exit 1
}