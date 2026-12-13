$ok = [bool](Get-Command Split-Path -ErrorAction SilentlyContinue)
"Split-Path found: $ok; location: $($ExecutionContext.SessionState.Path.CurrentLocation)"
"PS FileSystem drives:"
foreach ($d in $ExecutionContext.SessionState.Drive.GetAll()) { if ($d.Provider.Name -eq 'FileSystem') { "  name=[$($d.Name)] root=[$($d.Root)] cur=[$($d.CurrentLocation)]" } }
$all = [IO.DriveInfo]::GetDrives()
".NET DriveInfo: $($all.Count) entries; first 12:"
$n = 0
foreach ($x in $all) {
  $n++
  $t = try { $x.DriveType } catch { "ERR" }
  $fn = try { $x.RootDirectory.FullName } catch { "ERR" }
  $ex = try { $x.RootDirectory.Exists } catch { "ERR" }
  if ($n -le 12 -or -not $x.Name.StartsWith('/')) { "  #$n name=[$($x.Name)] type=$t root=[$fn] exists=$ex" }
}