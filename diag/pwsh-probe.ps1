$ok = $true
try { $null = Get-Command Split-Path -ErrorAction Stop } catch { $ok = $false }
"Split-Path found: $ok; startup errors: $($Error.Count); location: $($ExecutionContext.SessionState.Path.CurrentLocation)"
$Error | Select-Object -First 3 | ForEach-Object { "  $($_.Exception.GetType().FullName): $($_.Exception.Message)" }
"  fs drives: " + (($ExecutionContext.SessionState.Drive.GetAll() | Where-Object { $_.Provider.Name -eq 'FileSystem' } | ForEach-Object { "$($_.Name)=$($_.Root)" }) -join '; ')
"  strings: $([IO.Path]::Combine('/home/runner', 'docs')) | $([IO.Path]::GetFullPath('docs')) | $('/home/runner'.IndexOf('/', 1))"
"  PSModulePath: $env:PSModulePath"