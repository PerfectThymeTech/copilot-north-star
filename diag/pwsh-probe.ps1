# Why can't this PowerShell process find Split-Path? Reads PowerShell's own
# engine state and the CPU's instruction-set support; changes nothing.
$ok = $true
try { $null = Get-Command Split-Path -ErrorAction Stop } catch { $ok = $false }
"Split-Path found: $ok"
"runtime: $([Runtime.InteropServices.RuntimeInformation]::FrameworkDescription), PowerShell $($PSVersionTable.PSVersion)"
"cpu: $(([IO.File]::ReadLines('/proc/cpuinfo') | Where-Object { $_ -like 'model name*' } | Select-Object -First 1) -replace '^model name\s*:\s*','') x$([Environment]::ProcessorCount)"
"avx512f: $([System.Runtime.Intrinsics.X86.Avx512F]::IsSupported) avx2: $([System.Runtime.Intrinsics.X86.Avx2]::IsSupported)"
"startup errors: $($Error.Count)"
$Error | Select-Object -First 3 | ForEach-Object { "  $($_.Exception.GetType().FullName): $($_.Exception.Message)" }
"PowerShell drives: " + (($ExecutionContext.SessionState.Drive.GetAll() | Where-Object { $_.Provider.Name -eq 'FileSystem' } | ForEach-Object { "$($_.Name)=$($_.Root)" }) -join '; ')
"location: $($ExecutionContext.SessionState.Path.CurrentLocation)"
"strings: $('/home/runner/work'.Substring(1)) | $([IO.Path]::Combine('/home/runner', 'docs')) | $([IO.Path]::GetFullPath('docs'))"
"modules visible: $(@(Get-Module -ListAvailable).Count)"