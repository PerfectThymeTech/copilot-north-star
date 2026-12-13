#!/usr/bin/env bash
# Throwaway diagnostics: which condition makes PowerShell's module autoload fail
# in the agent's shell. Each line runs the same probe under one variation.
set +e
probe='$ErrorActionPreference = "Continue"; try { $p = Split-Path -Parent "/a/b/c"; "split=OK" } catch { "split=FAIL" }; try { "loc=" + (Resolve-Path .).Path } catch { "loc=FAIL" }'
run() { label="$1"; shift; printf '%-28s ' "$label:"; "$@" pwsh -NoProfile -NonInteractive -Command "$probe" 2>&1 | tr '\n' ' ' | cut -c1-200; echo; }
pwsh --version
run "as is" env
run "clean env (HOME, PATH)" env -i HOME="$HOME" PATH="$PATH"
run "without LD_PRELOAD" env -u LD_PRELOAD
run "without LD_LIBRARY_PATH" env -u LD_LIBRARY_PATH
run "without both LD_ vars" env -u LD_PRELOAD -u LD_LIBRARY_PATH
run "without PSModulePath" env -u PSModulePath
run "TERM=dumb" env TERM=dumb
run "stdin /dev/null" sh -c 'exec "$@" < /dev/null' sh
run "login shell" bash -lc 'exec "$0" "$@"'
echo "== validator, as is"; pwsh -NoProfile -NonInteractive -File tools/validate-docs.ps1 2>&1 | tail -2
echo "== done"