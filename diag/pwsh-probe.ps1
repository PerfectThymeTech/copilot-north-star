# Why can't this PowerShell process find Split-Path? Reads PowerShell's own
# engine state only: startup errors, current location, autoload preference,
# and how many modules it can see.
$ok = $true
try { $null = Get-Command Split-Path -ErrorAction Stop } catch { $ok = $false }
"Split-Path found: $ok"
"startup errors: $($Error.Count)"
$Error | Select-Object -First 4 | ForEach-Object { "  $($_.Exception.GetType().FullName): $($_.Exception.Message)" }
"location: $($ExecutionContext.SessionState.Path.CurrentLocation)"
"autoload preference: $PSModuleAutoloadingPreference"
"modules visible: $(@(Get-Module -ListAvailable).Count)"