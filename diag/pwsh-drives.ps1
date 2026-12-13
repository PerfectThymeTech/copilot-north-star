# Throwaway diagnostics: which "/" drive object does path parsing use?
$f = [Reflection.BindingFlags]'Public, NonPublic, Instance'
$t = [System.Management.Automation.PSDriveInfo]
$auto = $t.GetProperty('IsAutoMounted', $f)
function Show($d) { if ($null -eq $d) { return 'null' }; "#$([Runtime.CompilerServices.RuntimeHelpers]::GetHashCode($d)) name=[$($d.Name)] root=[$($d.Root)] colon=$($d.VolumeSeparatedByColon) auto=$($auto.GetValue($d))" }
$ss = $ExecutionContext.SessionState
"Split-Path loaded: $([bool](Get-Command Split-Path -ErrorAction SilentlyContinue))"
"current drive: $(Show $ss.Drive.Current)"
foreach ($s in 'global', 'script', 'local') { foreach ($d in $ss.Drive.GetAllAtScope($s)) { if ($d.Provider.Name -eq 'FileSystem') { "scope ${s}: $(Show $d)" } } }
foreach ($i in 1..3) { "Get('/') #${i}: $(Show $ss.Drive.Get('/'))" }
$d = $ss.Drive.Get('/')
$t.GetProperty('Root', $f).SetValue($d, '/'); $t.GetProperty('VolumeSeparatedByColon', $f).SetValue($d, $false); $auto.SetValue($d, $false)
"repaired: $(Show $d)"
foreach ($i in 1..2) { "Get('/') after repair #${i}: $(Show $ss.Drive.Get('/'))" }
foreach ($s in 'global', 'script', 'local') { foreach ($x in $ss.Drive.GetAllAtScope($s)) { if ($x.Provider.Name -eq 'FileSystem') { "scope $s after: $(Show $x)" } } }
try { $null = $ss.Path.SetLocation('/home'); "SetLocation('/home'): ok -> $($ss.Path.CurrentLocation)" } catch { "SetLocation('/home'): $($_.Exception.Message)" }
try { $null = $ss.Path.SetLocation('/:/home'); "SetLocation('/:/home'): ok -> $($ss.Path.CurrentLocation)" } catch { "SetLocation('/:/home'): $($_.Exception.Message)" }
"current drive now: $(Show $ss.Drive.Current)"
"Get('/') at end: $(Show $ss.Drive.Get('/'))"