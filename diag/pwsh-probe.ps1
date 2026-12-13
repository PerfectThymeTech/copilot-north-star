# Prints this process's PowerShell engine state when Split-Path can't be found.
$ok = $true
try { $null = Get-Command Split-Path -ErrorAction Stop } catch { $ok = $false }
if ($ok) { "OK"; exit 0 }
"FAIL pid=$PID"
"  startup errors: $($Error.Count)"
$Error | Select-Object -First 4 | ForEach-Object { "    $($_.Exception.GetType().FullName): $($_.Exception.Message)" }
"  drives: " + (($ExecutionContext.SessionState.Drive.GetAll() | ForEach-Object { "$($_.Name)[$($_.Provider.Name)]=$($_.Root)" }) -join '; ')
"  location: $($ExecutionContext.SessionState.Path.CurrentLocation)"
"  autoload pref: $PSModuleAutoloadingPreference"
"  modules visible: $(@(Get-Module -ListAvailable).Count)"
exit 1