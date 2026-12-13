$ok = [bool](Get-Command Split-Path -ErrorAction SilentlyContinue)
"Split-Path found: $ok; startup errors: $($Error.Count); location: $($ExecutionContext.SessionState.Path.CurrentLocation)"
foreach ($e in $Error) {
  "  error: $($e.Exception.GetType().FullName): $($e.Exception.Message)"
  if ($e.Exception.InnerException) { "  inner: $($e.Exception.InnerException.GetType().FullName): $($e.Exception.InnerException.Message)" }
  "  at: $($e.ScriptStackTrace) $($e.Exception.StackTrace -split "`n" | Out-String -Width 200)".Substring(0, 400)
}
try { $d = [IO.DriveInfo]::GetDrives(); "  DriveInfo.GetDrives: $($d.Count) -> " + (($d | ForEach-Object { $_.Name }) -join ' ') } catch { "  DriveInfo.GetDrives threw: $($_.Exception.GetType().FullName): $($_.Exception.Message)" }
try { $r = [IO.DriveInfo]::new('/'); "  DriveInfo('/'): ready=$($r.IsReady) type=$($r.DriveType) fs=$($r.DriveFormat)" } catch { "  DriveInfo('/') threw: $($_.Exception.Message)" }