"""tooling/ci/run-validate-docs.ps1, the documentation validator's entry point in agentic workflows."""

import os
import shutil
import subprocess
import tempfile
import textwrap
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
ENTRY = ROOT / "tooling/ci/run-validate-docs.ps1"

# The gh-aw sandbox's drive table when its first mount isn't a fixed disk: no ordinary
# "/" drive, only an auto-mounted one with a drive:path separator, and the location on Temp:.
BROKEN_SESSION = textwrap.dedent("""\
    param([string]$Script, [string]$Root)
    $f = [Reflection.BindingFlags]'Public, NonPublic, Instance'
    $s = [System.Management.Automation.SessionState].GetProperty('Internal', $f).GetValue($ExecutionContext.SessionState)
    $g = $s.GetType().GetProperty('GlobalScope', $f).GetValue($s)
    $null = $ExecutionContext.SessionState.Path.SetLocation('Temp:/')
    $null = $g.GetType().GetMethod('GetDrives', $f).Invoke($g, $null).Remove('/')
    $fs = $ExecutionContext.SessionState.Provider.GetOne('FileSystem')
    $bad = [System.Management.Automation.PSDriveInfo]::new('/', $fs, '/dev', '', $null)
    [System.Management.Automation.PSDriveInfo].GetProperty('IsAutoMounted', $f).SetValue($bad, $true)
    $g.GetType().GetMethod('GetAutomountedDrives', $f).Invoke($g, $null)['/'] = $bad
    & $Script -Root $Root
    exit $LASTEXITCODE
    """)

# Uses cmdlets and absolute paths, and stops on errors, as tools/validate-docs.ps1 does.
VALIDATOR = textwrap.dedent("""\
    param([string]$Root = (Split-Path -Parent $PSScriptRoot))
    $ErrorActionPreference = 'Stop'
    $names = @(Get-ChildItem -LiteralPath (Join-Path $Root 'docs') -File | ForEach-Object Name)
    Write-Output "validated: $($names -join ',')"
    """)


@unittest.skipIf(os.name == "nt", "the / drive exists only on Linux and macOS")
class ValidatorEntryPointTests(unittest.TestCase):
    def setUp(self):
        if not shutil.which("pwsh"):
            if os.environ.get("GITHUB_ACTIONS") == "true":
                self.fail("pwsh is required in CI")
            self.skipTest("pwsh is not installed")
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.tmp = Path(tmp.name)
        self.repo = self.tmp / "repo"
        (self.repo / "tools").mkdir(parents=True)
        (self.repo / "docs").mkdir()
        (self.repo / "docs/index.md").write_text("# Index\n", encoding="utf-8")
        self.session = self.tmp / "broken-session.ps1"
        self.session.write_text(BROKEN_SESSION, encoding="utf-8")

    def run_broken(self, script, validator_tail):
        (self.repo / "tools/validate-docs.ps1").write_text(VALIDATOR + validator_tail, encoding="utf-8")
        return subprocess.run(
            ["pwsh", "-NoProfile", "-NonInteractive", "-File", str(self.session), str(script), str(self.repo)],
            capture_output=True, text=True, timeout=120,
        )

    def test_repairs_the_drive_table_and_runs_the_validator(self):
        direct = self.run_broken(self.repo / "tools/validate-docs.ps1", "exit 0\n")
        self.assertNotEqual(direct.returncode, 0, "the broken drive table must break the validator itself")

        result = self.run_broken(ENTRY, "exit 0\n")
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertIn("validated: index.md", result.stdout)
        self.assertIn("replacing the auto-mounted / drive", result.stderr)

    def test_fails_when_the_validator_fails_or_sets_no_exit_code(self):
        for tail in ("exit 1\n", ""):
            with self.subTest(tail=tail or "no exit"):
                result = self.run_broken(ENTRY, tail)
                self.assertEqual(result.returncode, 1, result.stdout + result.stderr)


if __name__ == "__main__":
    unittest.main()
