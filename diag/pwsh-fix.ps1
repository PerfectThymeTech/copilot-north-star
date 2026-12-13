# Workaround test: create the FileSystem root drive if PowerShell didn't, then run the validator.
param([string]$Root)
if (-not (Get-PSDrive -Name '/' -PSProvider FileSystem -ErrorAction SilentlyContinue)) {
  "creating the / drive"
  $null = New-PSDrive -Name '/' -PSProvider FileSystem -Root '/' -Scope Global
}
Set-Location -LiteralPath $Root
"location now: $((Get-Location).Path); Split-Path: $([bool](Get-Command Split-Path -ErrorAction SilentlyContinue))"
& (Join-Path $Root 'tools/validate-docs.ps1') -Root $Root