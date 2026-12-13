# Throwaway diagnostics: PowerShell's own session state, to see why the
# validator can't find Split-Path or resolve paths in this shell.
# Uses only the engine API, so it works without any module loaded.
"version: $($PSVersionTable.PSVersion) on $($PSVersionTable.OS)"
"startup errors: $($Error.Count)"
$Error | Select-Object -First 5 | ForEach-Object { "  $($_.Exception.GetType().FullName): $($_.Exception.Message)" }
"drives:"
$ExecutionContext.SessionState.Drive.GetAll() | ForEach-Object { "  [$($_.Name)] provider=$($_.Provider.Name) root=[$($_.Root)] cur=[$($_.CurrentLocation)]" }
"location: [$($ExecutionContext.SessionState.Path.CurrentLocation)]"
"process cwd: [$([IO.Directory]::GetCurrentDirectory())]"
"temp path: [$([IO.Path]::GetTempPath())]"
try { "DriveInfo count: $(@([IO.DriveInfo]::GetDrives()).Count)" } catch { "DriveInfo error: $($_.Exception.GetType().FullName): $($_.Exception.Message)" }
"module path entries:"
($env:PSModulePath -split ':') | ForEach-Object { "  $_ exists=$([IO.Directory]::Exists($_))" }
"modules visible: $(@(Get-Module -ListAvailable).Count)"
try { $null = Get-Command Split-Path -ErrorAction Stop; "Split-Path: found" } catch { "Split-Path: $($_.Exception.Message)" }
try { "Resolve .: $($ExecutionContext.SessionState.Path.GetResolvedProviderPathFromPSPath('.', [ref]$null) -join ',')" } catch { "Resolve error: $($_.Exception.Message)" }