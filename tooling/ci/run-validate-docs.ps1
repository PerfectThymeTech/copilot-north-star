#!/usr/bin/env pwsh
<#
.SYNOPSIS
  Runs tools/validate-docs.ps1 in an agentic workflow's sandbox.
.DESCRIPTION
  PowerShell names every mount on Linux "/" and builds its "/" drive from the first
  mount that .NET lists. In the gh-aw agent sandbox (a chroot), "/" itself isn't a
  mount point, and the mount order varies by runner. When a mount such as /sys or
  /dev comes first, the "/" drive is marked auto-mounted. PowerShell then checks it
  on every lookup, finds no root directory for "/", and hands out a new,
  Windows-style drive (with a drive:path separator) that it can't store. Absolute
  paths turn into "/:/..." and module autoload fails ("The term 'Split-Path' is not
  recognized").

  This script replaces that drive in PowerShell's drive table with an ordinary "/"
  drive (engine APIs only, because cmdlets may not load yet), then runs the
  validator and returns its exit code. Where the drive is already right, or on
  Windows, it changes nothing. It fails if the repair or the validator can't run.
  Agentic workflows run it as:
    pwsh -NoProfile -File tooling/ci/run-validate-docs.ps1
#>
param([string]$Root = '')

$ErrorActionPreference = 'Stop'

function Get-NonPublic([object]$Target, [string]$Name) {
  $flags = [Reflection.BindingFlags]'Public, NonPublic, Instance'
  # No cmdlets here: they may not load until the drive is repaired.
  $members = $Target.GetType().GetMember($Name, $flags)
  if ($members.Count -eq 0) { throw "PowerShell's internals changed: $($Target.GetType().Name).$Name not found" }
  return $members[0]
}

function Repair-RootDrive {
  $session = (Get-NonPublic $ExecutionContext.SessionState 'Internal').GetValue($ExecutionContext.SessionState)
  $globalScope = (Get-NonPublic $session 'GlobalScope').GetValue($session)
  $drives = (Get-NonPublic $globalScope 'GetDrives').Invoke($globalScope, $null)
  $drive = $drives['/']
  if ($null -ne $drive -and $drive.Root -eq '/' -and -not $drive.VolumeSeparatedByColon) { return }

  [Console]::Error.WriteLine('run-validate-docs: replacing the auto-mounted / drive (sandbox mount order)')
  $scope = (Get-NonPublic $session 'CurrentScope').GetValue($session)
  while ($null -ne $scope) {
    $null = (Get-NonPublic $scope 'GetAutomountedDrives').Invoke($scope, $null).Remove('/')
    $null = (Get-NonPublic $scope 'GetDrives').Invoke($scope, $null).Remove('/')
    $scope = (Get-NonPublic $scope 'Parent').GetValue($scope)
  }
  $fileSystem = $ExecutionContext.SessionState.Provider.GetOne('FileSystem')
  $fixed = [System.Management.Automation.PSDriveInfo]::new('/', $fileSystem, '/', '', $null)
  # PowerShell clears the separator only for the drives it creates at startup; the setter isn't public.
  (Get-NonPublic $fixed 'VolumeSeparatedByColon').SetValue($fixed, $false)
  $null = (Get-NonPublic $globalScope 'NewDrive').Invoke($globalScope, @($fixed))
}

try {
  if (-not $IsWindows) { Repair-RootDrive }
  if (-not $Root) {
    $Root = [IO.Path]::GetFullPath([IO.Path]::Combine($PSScriptRoot, '..', '..'))
  } elseif (-not $PWD -and -not [IO.Path]::IsPathRooted($Root)) {
    # A broken startup drive can leave PowerShell without a working location.
    $null = $ExecutionContext.SessionState.Path.SetLocation([Environment]::CurrentDirectory)
  }
  $Root = $ExecutionContext.SessionState.Path.SetLocation($Root).ProviderPath
  $code = $null
  & ([IO.Path]::Combine($Root, 'tools', 'validate-docs.ps1')) -Root $Root -CompletionCode ([ref]$code)
  if ($null -eq $code) { throw 'tools/validate-docs.ps1 ended without reporting a completion code' }
  exit $code
}
catch {
  [Console]::Error.WriteLine("run-validate-docs: $($_.Exception.Message)")
  exit 1
}