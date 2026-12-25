#!/usr/bin/env pwsh
<#
.SYNOPSIS
  Validates the North Star documentation against the structure contracts in
  specs/001-north-star-docs-foundation/contracts/ and
  specs/002-licensing-cost-management/contracts/ (every page in a section folder,
  reference-style diagram Steps lists), and
  specs/003-governance-operating-model/contracts/ (optional 'length-justification' front matter
  for pages above 900 words), and the repository's root README (links, images, sync with
  section 01, glossary component names, at most 200 words, plus at most 100 words in the
  'How this repository is built' process section; specs/013-main-readme), and
  the icon register and icon checks (specs/014-icon-coverage), and the engineering projects
  page, checked like a section page plus its portfolio rules (specs/015-engineering-projects),
  the Copilot settings register checks R1 to R7 (specs/023-copilot-settings-baseline),
  the Agent 365 register checks A1 to A3 (specs/024-agent-365-settings-baseline),
  connector settings and pre-rollout checks (specs/026-connector-configuration-guide),
  and SharePoint controls, revalidation and branch mappings (specs/030-sharepoint-oversharing-controls).
.DESCRIPTION
  Failures make the script exit with code 1. Warnings are reported but do not fail the run.
  Requires PowerShell 7+. No external dependencies.
.PARAMETER Root
  Repository root. Defaults to the parent folder of this script.
.PARAMETER CompletionCode
  Optional reference that receives the final validation result before exit.
#>
[CmdletBinding()]
param(
  [string]$Root = (Split-Path -Parent $PSScriptRoot),
  [ref]$CompletionCode
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$failures = [System.Collections.Generic.List[string]]::new()
$warnings = [System.Collections.Generic.List[string]]::new()
$notes = [System.Collections.Generic.List[string]]::new()
function Fail([string]$m) { $script:failures.Add($m) }
function Warn([string]$m) { $script:warnings.Add($m) }
function Rel([string]$p) { [System.IO.Path]::GetRelativePath($Root, $p).Replace('\', '/') }

$docs = Join-Path $Root 'docs'
$appendix = Join-Path $docs '12-appendix'

function Read-Text([string]$p) { if (Test-Path $p) { Get-Content -Raw -LiteralPath $p } else { $null } }

# ---------- Markdown table helper ----------
function Get-TableRows([string]$text, [string]$afterHeading) {
  if (-not $text) { return @() }
  $lines = $text -split "`r?`n"
  $start = 0
  if ($afterHeading) {
    $start = [array]::IndexOf($lines, ($lines | Where-Object { $_ -match "^#{2,3}\s+$([regex]::Escape($afterHeading))\s*$" } | Select-Object -First 1))
    if ($start -lt 0) { return @() }
  }
  $rows = @()
  $inTable = $false
  for ($i = $start; $i -lt $lines.Count; $i++) {
    $l = $lines[$i]
    if ($l -match '^\|') {
      $inTable = $true
      if ($l -match '^\|\s*-{2,}') { continue }
      $cells = ($l.Trim().Trim('|') -split '\|') | ForEach-Object { $_.Trim() }
      $rows += , $cells
    }
    elseif ($inTable) { break }
  }
  if ($rows.Count -gt 1) { $rows = $rows[1..($rows.Count - 1)] } else { $rows = @() }  # drop header
  return $rows
}

# ---------- Glossary: roles and components ----------
$glossaryPath = Join-Path $appendix 'glossary.md'
$glossary = Read-Text $glossaryPath
$roles = @(Get-TableRows $glossary 'Canonical roles' | ForEach-Object { $_[0].ToLowerInvariant() })
$components = @(Get-TableRows $glossary 'Architecture components' | ForEach-Object { $_[0] })
if (-not $glossary) { Fail 'docs/12-appendix/glossary.md is missing' }
elseif ($roles.Count -eq 0) { Fail 'glossary.md has no canonical roles table' }

# ---------- Source register ----------
$sourceIds = @{}
$registerPath = Join-Path $appendix 'source-register.md'
$register = Read-Text $registerPath
$allowedStatus = 'verified', 'preview', 'limited', 'unverified', 'draft-only'
if (-not $register) { Fail 'docs/12-appendix/source-register.md is missing' }
else {
  foreach ($r in (Get-TableRows $register $null)) {
    if ($r.Count -lt 7) { Fail "source-register.md: row has fewer than 7 columns: $($r[0])"; continue }
    $id = $r[0]
    if ($id -notmatch '^S-\d{3,}$') { Fail "source-register.md: invalid id '$id'"; continue }
    if ($sourceIds.ContainsKey($id)) { Fail "source-register.md: duplicate id $id" }
    $sourceIds[$id] = $r[4]
    if ($r[3] -notmatch '^\d{4}-\d{2}-\d{2}$') { Fail "source-register.md: $id has an invalid Retrieved date '$($r[3])'" }
    if ($r[4] -notin $allowedStatus) { Fail "source-register.md: $id has an invalid status '$($r[4])'" }
  }
}

# ---------- Collect markdown pages ----------
$mdFiles = Get-ChildItem -Path $docs -Recurse -Filter *.md -File |
Where-Object { $_.FullName -notmatch '[\\/](assets|reference)[\\/]' }

# ---------- Front matter parser ----------
function Get-FrontMatter([string]$text) {
  $m = [regex]::Match($text, '^---\r?\n(.*?)\r?\n---\r?\n', 'Singleline')
  if (-not $m.Success) { return $null }
  $h = @{}
  foreach ($line in ($m.Groups[1].Value -split "`r?`n")) {
    if ($line -match '^([A-Za-z-]+):\s*(.*?)\s*(#.*)?$') { $h[$Matches[1]] = $Matches[2] }
  }
  return $h
}

$requiredHeadings = @(
  'Summary', 'Purpose and audience', 'Key considerations', 'Recommendations', 'Diagrams',
  'Security, governance, and measurement implications', 'Known limitations and status',
  'Deferred detail', 'Related sections', 'References')

$diagramDefs = @{}     # id -> file
$headingSeen = @{}     # duplicate ### heading detection
$productSvgs = [System.Collections.Generic.List[string]]::new()  # product-specific diagram files (icon checks)

# ---------- Section pages 01-11 (index.md and every other page in the section folder) ----------
$sectionPages = @(foreach ($sec in (Get-ChildItem -Path $docs -Directory | Where-Object { $_.Name -match '^(0[1-9]|1[01])-' } | Sort-Object Name)) {
  $idx = Join-Path $sec.FullName 'index.md'
  if (-not (Test-Path -LiteralPath $idx)) { Fail "$(Rel $idx) is missing" }
  Get-ChildItem -Path $sec.FullName -Filter *.md -File |
  Sort-Object @{ Expression = { $_.Name -ne 'index.md' } }, Name |
  ForEach-Object { [pscustomobject]@{ Section = $sec; Path = $_.FullName } }
})
# The engineering projects page is checked like a section page (specs/015-engineering-projects).
$epSectionPage = Join-Path $appendix 'engineering-projects.md'
if (Test-Path -LiteralPath $epSectionPage) { $sectionPages += [pscustomobject]@{ Section = (Get-Item -LiteralPath $appendix); Path = $epSectionPage } }
else { Fail 'docs/12-appendix/engineering-projects.md is missing' }
foreach ($sp in $sectionPages) {
  $sec = $sp.Section
  $page = $sp.Path
  $rel = Rel $page
  $text = Read-Text $page
  if (-not $text) { Fail "$rel is empty"; continue }

  # front matter
  $fm = Get-FrontMatter $text
  if (-not $fm) { Fail "$rel has no front matter" }
  else {
    foreach ($k in 'title', 'section', 'status', 'audience', 'last-reviewed') {
      if (-not $fm.ContainsKey($k) -or [string]::IsNullOrWhiteSpace($fm[$k])) { Fail "$rel front matter is missing '$k'" }
    }
    if ($fm.ContainsKey('section') -and $fm['section'] -ne $sec.Name) { Fail "$rel front matter section '$($fm['section'])' must equal folder '$($sec.Name)'" }
    if ($fm.ContainsKey('status') -and $fm['status'] -notin 'foundation', 'deferred') { Fail "$rel status must be foundation or deferred" }
    if ($fm.ContainsKey('last-reviewed') -and $fm['last-reviewed'] -notmatch '^\d{4}-\d{2}-\d{2}$') { Fail "$rel last-reviewed must be YYYY-MM-DD" }
    if ($fm.ContainsKey('audience')) {
      $aud = $fm['audience'].Trim('[', ']') -split ',' | ForEach-Object { $_.Trim().ToLowerInvariant() } | Where-Object { $_ }
      foreach ($a in $aud) { if ($a -notin $roles) { Fail "$rel audience '$a' is not in the glossary role list" } }
    }
    if ($fm.ContainsKey('diagram-style') -and $fm['diagram-style'] -ne 'reference') { Fail "$rel diagram-style must be 'reference' when set" }
  }
  $referenceStyle = ($fm -and $fm.ContainsKey('diagram-style') -and $fm['diagram-style'] -eq 'reference')

  $body = $text -replace '^---\r?\n.*?\r?\n---\r?\n', ''
  $lines = $body -split "`r?`n"

  # h1
  if (($lines | Where-Object { $_ -match '^# \S' } | Measure-Object).Count -lt 1) { Fail "$rel has no level-1 heading" }

  # required headings in order
  $h2 = @($lines | Where-Object { $_ -match '^## ' } | ForEach-Object { $_.Substring(3).Trim() })
  $pos = -1
  foreach ($req in $requiredHeadings) {
    $idx = [array]::IndexOf($h2, $req)
    if ($idx -lt 0) { Fail "$rel is missing heading '## $req'" }
    elseif ($idx -lt $pos) { Fail "$rel heading '## $req' is out of order" }
    else { $pos = $idx }
  }

  # sections by heading
  function Get-Block([string[]]$ls, [string]$name) {
    $start = [array]::IndexOf($ls, "## $name")
    if ($start -lt 0) { return '' }
    $end = $ls.Count
    for ($i = $start + 1; $i -lt $ls.Count; $i++) { if ($ls[$i] -match '^## ') { $end = $i; break } }
    return ($ls[($start + 1)..($end - 1)] -join "`n")
  }

  $summary = Get-Block $lines 'Summary'
  $summaryWords = @($summary -split '\s+' | Where-Object { $_ }).Count
  if ($summaryWords -gt 150) { Warn "$rel Summary has $summaryWords words (limit 150)" }

  $deferred = Get-Block $lines 'Deferred detail'
  $dLines = @($deferred -split "`n" | Where-Object { $_ -match 'Deferred:' })
  if ($dLines.Count -lt 1) { Fail "$rel needs at least one 'Deferred:' entry" }
  foreach ($d in $dLines) { if ($d -notmatch '\(deepen in .+\)') { Fail "$rel Deferred entry must name where it would be added: $($d.Trim())" } }

  $related = Get-Block $lines 'Related sections'
  if ($related -notmatch '\]\((\.\./|\./)[^)]+\)') { Fail "$rel needs at least one relative link in 'Related sections'" }

  $refs = Get-Block $lines 'References'
  if ($refs -notmatch '\[S-\d+\]') { Fail "$rel References must cite source ids like [S-nnn]" }

  # length warning (excluding diagrams and references)
  $core = ($lines -join "`n")
  $core = $core -replace '(?s)## Diagrams.*?(?=\n## )', ''
  $core = $core -replace '(?s)## References.*$', ''
  $words = @($core -split '\s+' | Where-Object { $_ }).Count
  $justification = if ($fm -and $fm.ContainsKey('length-justification')) { $fm['length-justification'].Trim().Trim('"', "'") } else { '' }
  if ($words -lt 400) { Warn "$rel is $words words outside diagrams and references (target about 400-900)" }
  elseif ($words -gt 900) {
    if ($justification) { $notes.Add("$rel is $words words, accepted: $justification") }
    else { Warn "$rel is $words words outside diagrams and references (target about 400-900; add a one-sentence 'length-justification' to the front matter if the extra content adds significant value)" }
  }
  elseif ($fm -and $fm.ContainsKey('length-justification')) { Warn "$rel has a 'length-justification' but is only $words words (unnecessary at 900 words or fewer)" }

  # diagrams
  $diagBlock = Get-Block $lines 'Diagrams'
  $dMatches = [regex]::Matches($diagBlock, '(?m)^### (D-\d{2}-\d{2}) – (.+)$')
  $tiers = @()
  for ($i = 0; $i -lt $dMatches.Count; $i++) {
    $m = $dMatches[$i]
    $id = $m.Groups[1].Value
    $start = $m.Index
    $end = if ($i + 1 -lt $dMatches.Count) { $dMatches[$i + 1].Index } else { $diagBlock.Length }
    $blk = $diagBlock.Substring($start, $end - $start)
    if ($diagramDefs.ContainsKey($id)) { Fail "$rel diagram id $id is defined more than once ($($diagramDefs[$id]))" }
    $diagramDefs[$id] = $rel
    if ($id -notmatch "^D-$($sec.Name.Substring(0,2))-") { Fail "$rel diagram id $id does not match the section number" }
    $tm = [regex]::Match($blk, '\*\*Tier\*\*:\s*(generic|product-specific)')
    if (-not $tm.Success) { Fail "$rel $id is missing **Tier** (generic or product-specific)" } else { $tiers += $tm.Groups[1].Value }
    foreach ($f in 'Legend', 'Caption', 'Description', 'Sources') {
      if ($blk -notmatch "\*\*$f\*\*:\s*\S") { Fail "$rel $id is missing **$f**" }
    }
    if ($tm.Success -and $tm.Groups[1].Value -eq 'generic' -and $blk -notmatch '```mermaid') { Fail "$rel $id is generic but has no mermaid block" }
    if ($tm.Success -and $tm.Groups[1].Value -eq 'product-specific') {
      if ($referenceStyle) {
        $sm = [regex]::Match($blk, '(?s)\*\*Steps\*\*:\s*\n(.*?)(?=\n\*\*[A-Z][a-z]+\*\*:|\z)')
        $stepCount = if ($sm.Success) { ([regex]::Matches($sm.Groups[1].Value, '(?m)^\d+\.\s+\S')).Count } else { 0 }
        if ($stepCount -lt 2) { Fail "$rel $id uses diagram-style reference but has no **Steps**: list with at least two numbered items" }
      }
      $im = [regex]::Match($blk, '!\[([^\]]+)\]\(([^)]+\.drawio\.svg)\)')
      if (-not $im.Success) { Fail "$rel $id is product-specific but has no ![alt](….drawio.svg) image with alt text" }
      else {
        $svgPath = Join-Path (Split-Path $page) $im.Groups[2].Value
        if (-not (Test-Path $svgPath)) { Fail "$rel $id references a missing file $($im.Groups[2].Value)" }
        else {
          $productSvgs.Add((Resolve-Path -LiteralPath $svgPath).Path)
          $svg = Get-Content -Raw -LiteralPath $svgPath
          if ($svg -notmatch 'content="&lt;mxfile') { Fail "$(Rel $svgPath) has no draw.io content metadata" }
          elseif ($svg -notmatch '&lt;mxGraphModel') { Fail "$(Rel $svgPath) draw.io XML must be stored uncompressed" }
          if ($svg -match 'assets/icons') { Fail "$(Rel $svgPath) references docs/assets/icons; icons must be embedded" }
        }
      }
    }
  }
  if ('generic' -notin $tiers) { Fail "$rel needs a generic diagram" }
  if ('product-specific' -notin $tiers) { Fail "$rel needs a product-specific diagram" }

  # duplicate ### headings across pages (warning)
  foreach ($l in $lines) {
    if ($l -match '^### (?!D-\d)(.+)$') {
      $k = $Matches[1].Trim().ToLowerInvariant()
      if ($headingSeen.ContainsKey($k) -and $headingSeen[$k] -ne $rel) { Warn "Duplicate heading '### $($Matches[1].Trim())' in $rel and $($headingSeen[$k])" }
      else { $headingSeen[$k] = $rel }
    }
  }
}

# ---------- Entry page ----------
$readme = Read-Text (Join-Path $docs 'README.md')
if (-not $readme) { Fail 'docs/README.md is missing' }
else {
  if ($readme -notmatch '(?m)^# \S') { Fail 'docs/README.md needs a title heading' }
  $e = [regex]::Matches($readme, '(?m)^### (D-00-\d{2}) – (.+)$')
  if ($e.Count -lt 1) { Fail 'docs/README.md needs a generic overview diagram with id D-00-nn' }
  foreach ($m in $e) { $diagramDefs[$m.Groups[1].Value] = 'docs/README.md' }
  foreach ($s in (Get-ChildItem $docs -Directory | Where-Object { $_.Name -match '^(0[1-9]|1[01])-' })) {
    if ($readme -notmatch [regex]::Escape($s.Name)) { Fail "docs/README.md does not link to section $($s.Name)" }
  }
  if ($readme -notmatch '12-appendix') { Fail 'docs/README.md does not link to the appendix' }
}

# ---------- Light checks: contributing and appendix pages ----------
foreach ($p in 'contributing.md', '12-appendix/glossary.md', '12-appendix/decision-log.md', '12-appendix/source-register.md',
  '12-appendix/diagram-index.md', '12-appendix/traceability.md', '12-appendix/exception-template.md', '12-appendix/revalidation-checklist.md',
  '12-appendix/icon-register.md', '12-appendix/engineering-projects.md') {
  $full = Join-Path $docs $p
  $t = Read-Text $full
  if (-not $t) { Fail "docs/$p is missing" }
  elseif ($t -notmatch '(?m)^# \S') { Fail "docs/$p needs a title heading" }
}

# ---------- Diagram index ----------
$indexText = Read-Text (Join-Path $appendix 'diagram-index.md')
$indexIds = @{}
foreach ($r in (Get-TableRows $indexText $null)) {
  $id = $r[0]
  if ($id -notmatch '^D-\d{2}-\d{2}$') { Fail "diagram-index.md: invalid id '$id'"; continue }
  if ($indexIds.ContainsKey($id)) { Fail "diagram-index.md lists $id more than once" }
  $indexIds[$id] = $true
}
foreach ($id in $diagramDefs.Keys) { if (-not $indexIds.ContainsKey($id)) { Fail "Diagram $id ($($diagramDefs[$id])) is not listed in diagram-index.md" } }
foreach ($id in $indexIds.Keys) { if (-not $diagramDefs.ContainsKey($id)) { Fail "diagram-index.md lists $id, which is not defined in any page" } }

# ---------- Decision log ----------
$dl = Read-Text (Join-Path $appendix 'decision-log.md')
if ($dl) {
  $dms = [regex]::Matches($dl, '(?m)^## (DR-\d{3}) – .+$')
  $seen = @{}
  $n = 0
  foreach ($m in $dms) {
    $n++
    $id = $m.Groups[1].Value
    if ($seen.ContainsKey($id)) { Fail "decision-log.md duplicate $id" }
    $seen[$id] = $true
    if ($id -ne ('DR-{0:000}' -f $n)) { Fail "decision-log.md ids must be sequential; expected DR-$('{0:000}' -f $n), found $id" }
  }
  $blocks = [regex]::Split($dl, '(?m)^(?=## DR-)') | Where-Object { $_ -match '^## DR-' }
  foreach ($b in $blocks) {
    $id = [regex]::Match($b, '^## (DR-\d{3})').Groups[1].Value
    foreach ($f in 'Status', 'Date', 'Context', 'Options considered', 'Decision', 'Consequences', 'Affects', 'Sources') {
      if ($b -notmatch "\*\*$f\*\*:\s*\S") { Fail "decision-log.md $id is missing **$f**" }
    }
    if ($b -notmatch '\*\*Status\*\*:\s*(proposed|accepted|superseded)') { Fail "decision-log.md $id has an invalid status" }
  }
}

# ---------- Traceability ----------
$tr = Read-Text (Join-Path $appendix 'traceability.md')
if ($tr) {
  $names = @{}
  foreach ($r in (Get-TableRows $tr $null)) {
    $c = $r[0]
    if ($names.ContainsKey($c)) { Fail "traceability.md lists component '$c' more than once" }
    $names[$c] = $true
    if ($components.Count -gt 0 -and $c -notin $components) { Fail "traceability.md component '$c' is not in the glossary" }
    if ($r.Count -lt 5 -or ($r[1..4] | Where-Object { [string]::IsNullOrWhiteSpace($_) })) { Fail "traceability.md row for '$c' has empty columns" }
  }
  foreach ($c in $components) { if (-not $names.ContainsKey($c)) { Warn "Glossary component '$c' has no traceability row" } }

  # section and requirement ids referenced by the traceability view must exist
  $specText = Read-Text (Join-Path $Root 'specs/001-north-star-docs-foundation/spec.md')
  $sectionNumbers = @(Get-ChildItem $docs -Directory | Where-Object { $_.Name -match '^\d\d-' } | ForEach-Object { $_.Name.Substring(0, 2) })
  foreach ($r in (Get-TableRows $tr $null)) {
    if ($r.Count -lt 5) { continue }
    foreach ($s in ($r[3] -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ })) {
      if ($s -notin $sectionNumbers) { Fail "traceability.md '$($r[0])' references unknown section '$s'" }
    }
    foreach ($q in ($r[4] -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ })) {
      if ($specText -and $specText -notmatch "\*\*$([regex]::Escape($q))\*\*") { Fail "traceability.md '$($r[0])' references unknown requirement '$q'" }
    }
  }
}

# ---------- Decision log Affects references ----------
if ($dl) {
  foreach ($m in [regex]::Matches($dl, '(?m)^- \*\*Affects\*\*:\s*(.+)$')) {
    foreach ($d in [regex]::Matches($m.Groups[1].Value, '\bD-\d\d-\d\d\b')) {
      if (-not $diagramDefs.ContainsKey($d.Value)) { Fail "decision-log.md Affects references unknown diagram $($d.Value)" }
    }
    foreach ($s in [regex]::Matches($m.Groups[1].Value, '\b(\d\d)-[a-z][a-z-]+\b')) {
      if (-not (Test-Path (Join-Path $docs $s.Value))) { Fail "decision-log.md Affects references unknown section folder $($s.Value)" }
    }
  }
}

# ---------- Every register source is cited (or draft-only / icon set) ----------
if ($register) {
  $citedText = (($mdFiles | Where-Object { $_.FullName -ne $registerPath } | ForEach-Object { Get-Content -Raw -LiteralPath $_.FullName }) -join "`n")
  foreach ($r in (Get-TableRows $register $null)) {
    if ($r.Count -lt 7) { continue }
    if ($r[4] -eq 'draft-only' -or $r[5] -match 'icon') { continue }
    if ($citedText -notmatch "\b$([regex]::Escape($r[0]))\b") { Fail "source-register.md: $($r[0]) is not cited by any page" }
  }
}

# ---------- Product-specific diagram labels vs traceability (warning) ----------
if ($tr -and $components.Count -gt 0) {
  $traced = @(Get-TableRows $tr $null | ForEach-Object { $_[0] })
  foreach ($svg in (Get-ChildItem $docs -Recurse -Filter *.drawio.svg -File | Where-Object { $_.FullName -notmatch '[\\/]assets[\\/]' })) {
    $t = [System.Net.WebUtility]::HtmlDecode((Get-Content -Raw -LiteralPath $svg.FullName))
    $labels = ([regex]::Matches($t, 'value="([^"]*)"') | ForEach-Object { $_.Groups[1].Value }) -join "`n"
    foreach ($c in $components) {
      if ($labels -match [regex]::Escape($c) -and $c -notin $traced) { Warn "$(Rel $svg.FullName) shows component '$c' that has no traceability row" }
    }
  }
}

# ---------- Exception template ----------
$ex = Read-Text (Join-Path $appendix 'exception-template.md')
if ($ex) { foreach ($f in 'Owner', 'Rationale', 'Expires') { if ($ex -notmatch "\*\*$f\*\*") { Fail "exception-template.md is missing the $f field" } } }

# ---------- Icons (specs/014-icon-coverage) ----------
# Reads the icon register's tables and the embedded draw.io XML of every product-specific diagram.
function Get-IconName([string]$v) {
  if (-not $v) { return '' }
  $s = [System.Net.WebUtility]::HtmlDecode($v)
  $s = [regex]::Replace($s, '(?i)<br\s*/?>', ' ')
  $s = [regex]::Replace($s, '<[^>]+>', '')
  return ([regex]::Replace($s, '\s+', ' ')).Trim()
}
function Get-IconFingerprint([string]$style) {
  $m = [regex]::Match($style, 'image=data:image/svg\+xml,([A-Za-z0-9+/=]+)')
  if (-not $m.Success) { return $null }
  return [Convert]::ToHexString([System.Security.Cryptography.SHA256]::HashData([System.Text.Encoding]::ASCII.GetBytes($m.Groups[1].Value))).Substring(0, 16)
}
function Get-CellGeometry($c) {
  $g = $c.SelectSingleNode('mxGeometry')
  if (-not $g) { return '' }
  return ('{0},{1},{2},{3}' -f $g.GetAttribute('x'), $g.GetAttribute('y'), $g.GetAttribute('width'), $g.GetAttribute('height'))
}
function Get-DiagramIconNodes([string]$path) {
  $raw = Get-Content -Raw -LiteralPath $path
  $m = [regex]::Match($raw, 'content="([^"]*)"')
  if (-not $m.Success) { return @() }
  [xml]$x = [System.Net.WebUtility]::HtmlDecode($m.Groups[1].Value)
  $cells = @($x.SelectNodes('//mxCell'))
  $kids = @{}
  $innerByGeom = @{}
  foreach ($c in $cells) {
    $p = $c.GetAttribute('parent')
    if (-not $kids.ContainsKey($p)) { $kids[$p] = [System.Collections.Generic.List[object]]::new() }
    $kids[$p].Add($c)
    $st = $c.GetAttribute('style')
    if ($p -eq '1' -and $st.StartsWith('text;') -and $st.Contains('fontStyle=2')) { $innerByGeom[(Get-CellGeometry $c)] = Get-IconName $c.GetAttribute('value') }
  }
  $nodes = [System.Collections.Generic.List[object]]::new()
  foreach ($c in $cells) {
    if ($c.GetAttribute('vertex') -ne '1' -or $c.GetAttribute('parent') -ne '1') { continue }
    $st = $c.GetAttribute('style')
    $own = Get-IconFingerprint $st
    $children = if ($kids.ContainsKey($c.GetAttribute('id'))) { $kids[$c.GetAttribute('id')] } else { @() }
    $childFps = @($children | ForEach-Object { Get-IconFingerprint $_.GetAttribute('style') } | Where-Object { $_ })
    $placeholder = $st.Contains('dashed=1') -and $st.Contains('fillColor=#ffffff') -and $st.Contains('strokeColor=#605e5c') -and $st.Contains('verticalLabelPosition=bottom')
    if (-not ($own -or $childFps.Count -or $placeholder)) { continue }
    $inner = @($children | Where-Object { $_.GetAttribute('style').Contains('fontStyle=2') } | ForEach-Object { Get-IconName $_.GetAttribute('value') }) | Select-Object -First 1
    if ($placeholder -and -not $inner) { $g = Get-CellGeometry $c; if ($innerByGeom.ContainsKey($g)) { $inner = $innerByGeom[$g] } }
    $name = if ($inner) { $inner } else { Get-IconName $c.GetAttribute('value') }
    $fps = @(if ($own) { $own } else { $childFps })
    $nodes.Add(@{ Name = $name; Key = $name.ToLowerInvariant(); Fps = ($fps -join ','); Count = $fps.Count; Placeholder = $placeholder; Diagram = (Rel $path) })
  }
  return $nodes
}

$iconKinds = 'official icon set', 'logo exception', 'family logo', 'Microsoft 365 glyph', 'Fluent UI System Icons glyph', 'third-party logo'
$iconRegister = Read-Text (Join-Path $appendix 'icon-register.md')
$iconRows = @()
$iconExceptions = @{}
if (-not $iconRegister) { Fail 'icon-register.md: the page is missing' }
else {
  # I-REG: register table and exception list
  $iconRows = @(Get-TableRows $iconRegister 'Register')
  if ($iconRegister -notmatch '(?m)^## Register\s*$' -or $iconRows.Count -eq 0) { Fail 'icon-register.md: no ## Register table'; $iconRows = @() }
  $expected = 1
  foreach ($r in $iconRows) {
    if ($r.Count -lt 6) { Fail "icon-register.md: row '$($r -join ' | ')' has fewer than 6 cells"; continue }
    if (@($r[0..5] | Where-Object { -not $_ }).Count) { Fail "icon-register.md: row $($r[0]) has an empty cell" }
    if ($r[0] -ne "$expected") { Fail "icon-register.md: row number $($r[0]) is not sequential (expected $expected)" }
    $expected++
    $sid = [regex]::Match($r[4], 'S-\d{3,}').Value
    if (-not $sid -or -not $sourceIds.ContainsKey($sid)) { Fail "icon-register.md: row $($r[0]) cites unknown source '$($r[4])'" }
    if ($r[5] -notin $iconKinds) { Fail "icon-register.md: row $($r[0]) has kind '$($r[5])' outside the allowed list" }
  }
  foreach ($r in @(Get-TableRows $iconRegister 'Exceptions')) {
    if ($r.Count -lt 3 -or -not $r[2]) { Fail "icon-register.md: exception '$($r[0])' has an empty reason" }
    if ($r[0]) { $iconExceptions[(Get-IconName $r[0]).ToLowerInvariant()] = $true }
  }
}
$iconNodes = [System.Collections.Generic.List[object]]::new()
foreach ($svgPath in ($productSvgs | Select-Object -Unique)) { foreach ($n in (Get-DiagramIconNodes $svgPath)) { $iconNodes.Add($n) } }
# I-PH: placeholders only for names on the exception list
foreach ($n in $iconNodes) {
  if ($n.Placeholder -and -not $iconExceptions.ContainsKey($n.Key)) { Fail "$($n.Diagram) has a placeholder '$($n.Name)' that is not on the icon register's exception list" }
}
# I-CON: one name shows one set of icons in every product-specific diagram
$byName = @{}
foreach ($n in $iconNodes) {
  if ($n.Placeholder -or -not $n.Key) { continue }
  if (-not $byName.ContainsKey($n.Key)) { $byName[$n.Key] = [ordered]@{} }
  if (-not $byName[$n.Key].Contains($n.Fps)) { $byName[$n.Key][$n.Fps] = $n }
}
foreach ($k in $byName.Keys) {
  $seen = @($byName[$k].Values)
  if ($seen.Count -gt 1) { Fail "'$($seen[0].Name)' shows different icons in $($seen[0].Diagram) and $($seen[1].Diagram)" }
}
# I-VAR: the listed variants of one register row show one icon
$singleByName = @{}
foreach ($n in $iconNodes) { if (-not $n.Placeholder -and $n.Count -eq 1 -and -not $singleByName.ContainsKey($n.Key)) { $singleByName[$n.Key] = [System.Collections.Generic.List[object]]::new() }; if (-not $n.Placeholder -and $n.Count -eq 1) { $singleByName[$n.Key].Add($n) } }
foreach ($r in $iconRows) {
  if ($r.Count -lt 6) { continue }
  $cell = $r[2] -replace '^\s*e\.g\.\s*', ''
  $found = [ordered]@{}
  foreach ($v in ($cell -split '(?<!\\);')) {
    $key = (Get-IconName ($v -replace '\\;', ';')).ToLowerInvariant()
    if (-not $key -or -not $singleByName.ContainsKey($key)) { continue }
    foreach ($n in $singleByName[$key]) { if (-not $found.Contains($n.Fps)) { $found[$n.Fps] = $n } }
  }
  $seen = @($found.Values)
  if ($seen.Count -gt 1) { Fail "icon-register.md row $($r[0]) '$($r[1])': variants show different icons ($($seen[0].Name) in $($seen[0].Diagram), $($seen[1].Name) in $($seen[1].Diagram))" }
}
# I-UNI: one glyph per register row; only family logos share an icon
function Get-GlyphIdentity([string]$file) {
  $s = [System.IO.Path]::GetFileNameWithoutExtension($file).ToLowerInvariant()
  $s = $s -replace '\s*\([^)]*\)$', ''
  $s = $s -replace '( filled)?( bw| color) icon$', ''
  $s = $s -replace '[ \-]+', '_'
  $s = $s -replace '_(10|12|16|20|24|28|32|48)_(regular|filled|color|light)$', ''
  return ($s -replace '(_blue|_teams)?_(dark|gray|light)$', '')
}
$byGlyph = [ordered]@{}
foreach ($r in $iconRows) {
  if ($r.Count -lt 6 -or -not $r[3]) { continue }
  $g = Get-GlyphIdentity $r[3]
  if (-not $byGlyph.Contains($g)) { $byGlyph[$g] = [System.Collections.Generic.List[object]]::new() }
  $byGlyph[$g].Add($r)
}
foreach ($g in $byGlyph.Keys) {
  $rs = @($byGlyph[$g])
  if ($rs.Count -gt 1 -and @($rs | Where-Object { $_[5] -ne 'family logo' }).Count -gt 1) {
    Fail "icon-register.md: glyph '$g' is used by rows $(($rs | ForEach-Object { "$($_[0]) ('$($_[3])')" }) -join ', ')"
  }
}

# ---------- Engineering projects portfolio (specs/015-engineering-projects) ----------
# Reads docs/12-appendix/engineering-projects.md once; each failure names its check (P1 to P10) and the project or row.
$epPath = Join-Path $appendix 'engineering-projects.md'
$ep = Read-Text $epPath
$epEntries = [ordered]@{}
if ($ep) {
  $epStages = @('Foundation', 'Controlled pilot', 'Production', 'Scale', 'Agentic enterprise')
  $epWorkstreams = @('Licensing and cost', 'Governance and extensibility', 'Security and compliance', 'Integration', 'Adoption, measurement, and continuous evaluation')
  $epFields = @('Gaps', 'Outcome', 'Component', 'Workstream', 'Owner', 'Stage', 'Gate criteria', 'Dependencies', 'Effort', 'Success measure', 'Class', 'Security and compliance')
  $epClasses = @('Copilot or Cowork', 'Combined', 'Automation only')
  function Get-EpSlug([string]$h) { return (($h.ToLowerInvariant() -replace '[^\p{L}\p{N}\- _]', '') -replace ' ', '-') }

  # P1: entry headings and ids
  $epIdCount = @{}
  foreach ($m in [regex]::Matches($ep, '(?m)^#### (\S+) – (.+?)\r?$')) {
    $id = $m.Groups[1].Value
    if ($id -notmatch '^EP-\d{2}$') { Fail "engineering-projects.md P1: malformed id '$id'"; continue }
    $epIdCount[$id] = 1 + $(if ($epIdCount.ContainsKey($id)) { $epIdCount[$id] } else { 0 })
    $rest = $ep.Substring($m.Index + $m.Length)
    $next = [regex]::Match($rest, '(?m)^#{2,4} ')
    $body = if ($next.Success) { $rest.Substring(0, $next.Index) } else { $rest }
    if (-not $epEntries.Contains($id)) { $epEntries[$id] = @{ Name = $m.Groups[2].Value.Trim(); Body = $body; Heading = "$id – $($m.Groups[2].Value.Trim())" } }
  }
  foreach ($id in $epIdCount.Keys) { if ($epIdCount[$id] -gt 1) { Fail "engineering-projects.md P1: $id appears $($epIdCount[$id]) times among the entry headings" } }
  $epRetired = @(Get-TableRows $ep 'Engineering projects: retired projects' | ForEach-Object { $_[0] })
  foreach ($id in $epRetired) { if ($id -notmatch '^EP-\d{2}$') { Fail "engineering-projects.md P1: malformed retired id '$id'" } }

  # P3 and P4: field tables and values
  $epValues = @{}
  foreach ($id in $epEntries.Keys) {
    $rows = @(Get-TableRows $epEntries[$id].Body $null)
    $names = @($rows | ForEach-Object { $_[0] })
    $v = @{}
    foreach ($r in $rows) { if ($r.Count -ge 2) { $v[$r[0]] = $r[1] } }
    $epValues[$id] = $v
    foreach ($f in $epFields) { if (-not $v.ContainsKey($f) -or [string]::IsNullOrWhiteSpace($v[$f])) { Fail "engineering-projects.md P3: $id lacks the '$f' field or its value" } }
    if (($names -join '|') -ne ($epFields -join '|') -and $names.Count -eq $epFields.Count) { Fail "engineering-projects.md P3: $id fields are out of order" }
    elseif ($names.Count -ne $epFields.Count) { Fail "engineering-projects.md P3: $id has $($names.Count) fields (twelve required)" }
    if ($v['Workstream'] -and $v['Workstream'] -notin $epWorkstreams) { Fail "engineering-projects.md P4: $id workstream '$($v['Workstream'])' isn't one of the five" }
    if ($v['Stage'] -and $v['Stage'] -notin $epStages) { Fail "engineering-projects.md P4: $id stage '$($v['Stage'])' isn't one of the five" }
    if ($v['Effort'] -and $v['Effort'] -notin @('S', 'M', 'L', 'XL')) { Fail "engineering-projects.md P4: $id effort '$($v['Effort'])' isn't S, M, L, or XL" }
    if ($v['Class'] -and ($v['Class'] -replace ' \(planned\)$', '') -notin $epClasses) { Fail "engineering-projects.md P4: $id class '$($v['Class'])' isn't one of the three" }
    if ($v['Component']) { foreach ($c in ($v['Component'] -split ',\s*')) { if ($c -notin $components) { Fail "engineering-projects.md P4: $id component '$c' isn't a glossary architecture component" } } }
    if ($v['Owner']) {
      $o = $v['Owner'].ToLowerInvariant()
      if (-not @($roles | Where-Object { $o.StartsWith($_) }).Count) { Fail "engineering-projects.md P4: $id owner '$($v['Owner'])' doesn't start with a glossary role" }
    }
  }

  # P2: summary table and entries
  $epSummary = @(Get-TableRows $ep 'Engineering projects: portfolio summary')
  $epSummaryIds = @()
  foreach ($r in $epSummary) {
    $lm = [regex]::Match($r[0], '^\[([^\]]+)\]\(([^)]+)\)$')
    $id = if ($lm.Success) { $lm.Groups[1].Value } else { $r[0] }
    $epSummaryIds += $id
    if ($id -in $epRetired) { Fail "engineering-projects.md P1: $id is in both the summary table and the Retired projects table" }
    if (-not $epEntries.Contains($id)) { Fail "engineering-projects.md P2: summary row $id has no entry"; continue }
    $want = '#' + (Get-EpSlug $epEntries[$id].Heading)
    if (-not $lm.Success -or $lm.Groups[2].Value -ne $want) { Fail "engineering-projects.md P2: summary link for $id doesn't point to $want" }
    $v = $epValues[$id]
    $pairs = @(@('Name', $epEntries[$id].Name), @('Workstream', $v['Workstream']), @('Stage', $v['Stage']), @('Effort', $v['Effort']), @('Class', $v['Class']))
    for ($k = 0; $k -lt 5; $k++) { if ($r.Count -gt $k + 1 -and $r[$k + 1] -ne $pairs[$k][1]) { Fail "engineering-projects.md P2: $id $($pairs[$k][0]) differs between the summary and the entry" } }
  }
  foreach ($id in $epEntries.Keys) { if ($id -notin $epSummaryIds) { Fail "engineering-projects.md P2: entry $id has no summary row" } }

  # P7: dependencies, catalog building projects, cycles
  $epDeps = @{}
  foreach ($id in $epEntries.Keys) {
    $deps = @([regex]::Matches([string]$epValues[$id]['Dependencies'], 'EP-\d{2}') | ForEach-Object { $_.Value })
    $epDeps[$id] = $deps
    foreach ($d in $deps) {
      if (-not $epEntries.Contains($d)) { Fail "engineering-projects.md P7: $id depends on $d, which isn't an active project"; continue }
      $si = [array]::IndexOf($epStages, [string]$epValues[$id]['Stage']); $di = [array]::IndexOf($epStages, [string]$epValues[$d]['Stage'])
      if ($si -ge 0 -and $di -gt $si) { Fail "engineering-projects.md P7: $id depends on $d, which is placed at a later stage" }
    }
  }
  foreach ($r in @(Get-TableRows $ep 'Engineering projects: catalog task enhancements')) {
    $b = [regex]::Match([string]$r[1], 'EP-\d{2}')
    $task = ([string]$r[0] -split ' \(')[0]
    if (-not $b.Success -or -not $epEntries.Contains($b.Value)) { Fail "engineering-projects.md P7: catalog task '$task' has building project '$($r[1])', which isn't an active project" }
  }
  $epState = @{}
  function Test-EpCycle([string]$n, [string[]]$path) {
    $script:epState[$n] = 1
    foreach ($d in $script:epDeps[$n]) {
      if (-not $script:epDeps.ContainsKey($d)) { continue }
      if ($script:epState[$d] -eq 1) { Fail "engineering-projects.md P7: dependency cycle $(($path + $d) -join ' -> ')" }
      elseif (-not $script:epState[$d]) { Test-EpCycle $d ($path + $d) }
    }
    $script:epState[$n] = 2
  }
  foreach ($id in $epEntries.Keys) { if (-not $epState[$id]) { Test-EpCycle $id @($id) } }

  # P5 and P6: labeled work steps and the class rule
  foreach ($id in $epEntries.Keys) {
    $body = $epEntries[$id].Body
    $wi = $body.IndexOf('**Work steps**:')
    if ($wi -lt 0) { Fail "engineering-projects.md P5: $id has no '**Work steps**:' list"; continue }
    $steps = @([regex]::Matches($body.Substring($wi), '(?m)^\d+\. (.*?)\r?$') | ForEach-Object { $_.Groups[1].Value })
    if ($steps.Count -lt 3 -or $steps.Count -gt 6) { Fail "engineering-projects.md P5: $id has $($steps.Count) work steps (three to six)" }
    $c = 0; $tl = 0
    for ($k = 0; $k -lt $steps.Count; $k++) {
      if ($steps[$k] -match '^Copilot or Cowork: ') { $c++ }
      elseif ($steps[$k] -match '^Tool: ') { $tl++ }
      elseif ($steps[$k] -notmatch '^Person: ') { Fail "engineering-projects.md P5: $id step $($k + 1) doesn't start with 'Copilot or Cowork:', 'Tool:', or 'Person:'" }
    }
    $derived = if ($c -and -not $tl) { 'Copilot or Cowork' } elseif ($c -and $tl) { 'Combined' } elseif ($tl) { 'Automation only' } else { $null }
    if (-not $derived) { Fail "engineering-projects.md P6: $id has no step labeled 'Copilot or Cowork:' or 'Tool:'" }
    elseif ($epValues[$id]['Class'] -and ($epValues[$id]['Class'] -replace ' \(planned\)$', '') -ne $derived) { Fail "engineering-projects.md P6: $id class '$($epValues[$id]['Class'])' doesn't match its steps ($derived)" }
  }

  # P8: acknowledged item relevance marks
  foreach ($r in @(Get-TableRows $ep 'Engineering projects: acknowledged items')) {
    $rel8 = [string]$r[$r.Count - 1]
    $item8 = ([string]$r[0] -split ' \(')[0]
    if ($rel8 -cnotin @('relevance to be judged', 'relevant', 'not relevant')) { Fail "engineering-projects.md P8: acknowledged item '$item8' has relevance '$rel8'" }
  }

  # P10: D-12-01 shows every active id once; D-12-02's arrows equal the dependencies between projects
  foreach ($did in 'D-12-01', 'D-12-02') {
    $hm = [regex]::Match($ep, "(?m)^### $did – ")
    $mer = ''
    if ($hm.Success) {
      $rest10 = $ep.Substring($hm.Index + $hm.Length)
      $nx10 = [regex]::Match($rest10, '(?m)^#{2,3} ')
      $blk10 = if ($nx10.Success) { $rest10.Substring(0, $nx10.Index) } else { $rest10 }
      $mm10 = [regex]::Match($blk10, '(?s)```mermaid\r?\n(.*?)```')
      if ($mm10.Success) { $mer = $mm10.Groups[1].Value }
    }
    if (-not $mer) { Fail "engineering-projects.md P10: $did has no Mermaid block"; continue }
    if ($did -eq 'D-12-01') {
      $shown = @([regex]::Matches($mer, '(?m)^\s*EP(\d{2})\[') | ForEach-Object { "EP-$($_.Groups[1].Value)" })
      foreach ($id in $epEntries.Keys) {
        $c10 = @($shown | Where-Object { $_ -eq $id }).Count
        if ($c10 -ne 1) { Fail "engineering-projects.md P10: D-12-01 shows $id $c10 times (exactly once)" }
      }
      foreach ($id in @($shown | Select-Object -Unique)) { if (-not $epEntries.Contains($id)) { Fail "engineering-projects.md P10: D-12-01 shows $id, which isn't an active project" } }
    }
    else {
      $arrows = @([regex]::Matches($mer, '(?m)^\s*EP(\d{2})\s*-->\s*EP(\d{2})\s*\r?$') | ForEach-Object { "EP-$($_.Groups[1].Value) --> EP-$($_.Groups[2].Value)" })
      $wanted = @(foreach ($id in $epEntries.Keys) { foreach ($d in $epDeps[$id]) { if ($epEntries.Contains($d)) { "$d --> $id" } } })
      foreach ($w in $wanted) { if ($w -notin $arrows) { Fail "engineering-projects.md P10: D-12-02 lacks the arrow $w" } }
      foreach ($a in $arrows) { if ($a -notin $wanted) { Fail "engineering-projects.md P10: D-12-02 has the arrow $a, which no entry lists" } }
    }
  }

  # P9: content rules
  if ($ep -match 'GitHub Copilot') { Fail 'engineering-projects.md P9: the page names GitHub Copilot' }
  $price = [regex]::Match($ep, '(\$|€|£)\s?\d|\b(USD|EUR|GBP)\s?\d|\d\s?(USD|EUR|GBP)\b')
  if ($price.Success) { Fail "engineering-projects.md P9: price pattern '$($price.Value)'" }
}

function Get-SectionBody([string]$text, [string]$heading, [string]$level = '###', [switch]$Unique) {
  $headings = [regex]::Matches($text, "(?m)^$level\s+$([regex]::Escape($heading))\s*\r?$")
  if (-not $headings.Count -or ($Unique -and $headings.Count -ne 1)) { return $null }
  $hm = $headings[0]
  $rest = $text.Substring($hm.Index + $hm.Length)
  $nx = [regex]::Match($rest, '(?m)^#{1,6} ')
  if ($nx.Success) { return $rest.Substring(0, $nx.Index) }
  return $rest
}

# Unlike Get-TableRows, keep the header and never borrow a table from a later heading.
function Get-SectionTable([string]$text, [string]$heading, [switch]$SingleTable) {
  $body = Get-SectionBody $text $heading -Unique:$SingleTable
  if ($null -eq $body) { return $null }
  $header = $null; $rows = [System.Collections.Generic.List[object]]::new(); $inTable = $false
  $needsSeparator = $false
  foreach ($l in ($body -split "`r?`n")) {
    if ($l -match '^\s*\|') {
      if (-not $inTable -and $null -ne $header) { return $null }
      $inTable = $true
      if (-not $SingleTable -and $l -match '^\s*\|\s*:?-{2,}') { continue }
      $s = $l.Trim()
      if ($s.StartsWith('|')) { $s = $s.Substring(1) }
      if ($s.EndsWith('|') -and -not $s.EndsWith('\|')) { $s = $s.Substring(0, $s.Length - 1) }
      $cells = @(($s -split '(?<!\\)\|') | ForEach-Object { $_.Trim() })
      if ($null -eq $header) { $header = $cells; $needsSeparator = $SingleTable }
      elseif ($needsSeparator) {
        if ($cells.Count -ne $header.Count -or @($cells -notmatch '^:?-{2,}:?$').Count -gt 0) { return $null }
        $needsSeparator = $false
      }
      else { $rows.Add($cells) }
    }
    elseif ($inTable) {
      if (-not $SingleTable) { break }
      $inTable = $false
    }
  }
  if ($needsSeparator) { return $null }
  return @{ Header = $header; Rows = @($rows); Body = $body }
}

# ---------- Copilot settings register (specs/023-copilot-settings-baseline) ----------
# Reads the register's two tables and the revalidation checklist; each failure names its check (R1 to R7) and the setting.
$csrPath = Join-Path $docs '05-security-compliance-responsible-ai/copilot-settings-baseline.md'
$csr = Read-Text $csrPath
if (-not $csr) { Fail 'Copilot settings register R1: docs/05-security-compliance-responsible-ai/copilot-settings-baseline.md is missing' }
else {
  $csrStages = @('Foundation', 'Controlled pilot', 'Production', 'Scale')
  $csrValueClasses = @('On', 'Scoped to groups', 'Off until evaluated', 'Off (decided)')
  $csrClasses = $csrValueClasses + @('Fixed by Microsoft', 'Linked elsewhere')
  $csrApprovers = @('AI council', 'platform owner', 'none')
  $csrFixedDeviate = @{ 'Fixed by Microsoft' = 'Not applicable: Microsoft enforces it'; 'Linked elsewhere' = 'Decided at the linked home' }
  $csrSpecs = [ordered]@{
    'Copilot settings register: values'    = @('Setting', 'Category', 'Path or policy', 'Scope', 'Microsoft default', 'Foundation', 'Controlled pilot', 'Production', 'Scale', 'Class', 'Role', 'License', 'Status', 'Sources')
    'Copilot settings register: rationale' = @('Setting', 'Why', 'Trade-off', 'Deviate when', 'Approver', 'Verify', 'Roll back')
  }
  $csrTables = @{}
  foreach ($h in $csrSpecs.Keys) {
    $tb = Get-SectionTable $csr $h
    $want = $csrSpecs[$h]
    if ($null -eq $tb -or $null -eq $tb.Header) { Fail "Copilot settings register R1: the page has no table under '### $h'"; continue }
    if (($tb.Header -join '|') -cne ($want -join '|')) { Fail "Copilot settings register R1: the table under '### $h' has the columns '$($tb.Header -join ' | ')' (required: '$($want -join ' | ')')"; continue }
    if ($tb.Rows.Count -eq 0) { Fail "Copilot settings register R1: the table under '### $h' has no rows"; continue }
    # R2: every row is complete; rows become name -> value maps keyed by column
    $maps = [System.Collections.Generic.List[object]]::new()
    foreach ($cells in $tb.Rows) {
      $name = if ($cells.Count -gt 0 -and $cells[0]) { $cells[0] } else { '(unnamed row)' }
      if ($cells.Count -ne $want.Count) { Fail "Copilot settings register R2: '$name' has $($cells.Count) cells in the $($h -replace '^.*: ') table ($($want.Count) required)" }
      $v = [ordered]@{}
      for ($k = 0; $k -lt $want.Count; $k++) {
        $v[$want[$k]] = if ($k -lt $cells.Count) { $cells[$k] } else { '' }
        if ($k -lt $cells.Count -and [string]::IsNullOrWhiteSpace($v[$want[$k]])) { Fail "Copilot settings register R2: '$name' has an empty '$($want[$k])' cell in the $($h -replace '^.*: ') table" }
      }
      $maps.Add($v)
    }
    $csrTables[$h] = @($maps)
  }
  # R1: the register link at each required location (FR-001, FR-013); other links on those pages don't count
  $csrInboundLinks = @(
    @{ Path = '02-target-architecture/logical-architecture.md'; Heading = 'Logical architecture: Control plane'; Row = 'Copilot settings and release preferences'; Target = '../05-security-compliance-responsible-ai/copilot-settings-baseline.md' }
    @{ Path = '10-roadmap-maturity/capabilities-and-controls.md'; Heading = 'Capabilities and controls: Microsoft controls by stage'; Row = 'Foundation'; Target = '../05-security-compliance-responsible-ai/copilot-settings-baseline.md' }
    @{ Path = '05-security-compliance-responsible-ai/control-baseline.md'; Heading = 'Control baseline default settings'; Target = './copilot-settings-baseline.md' }
  )
  foreach ($link in $csrInboundLinks) {
    $page = Read-Text (Join-Path $docs $link.Path)
    $location = $link.Heading
    if ($link.ContainsKey('Row')) {
      $location = "$location / $($link.Row)"
      $content = @(Get-TableRows $page $link.Heading | Where-Object { $_[0] -ceq $link.Row } | ForEach-Object { $_ -join '|' }) -join "`n"
    }
    else {
      $content = [regex]::Match([string]$page, "(?ms)^### $([regex]::Escape($link.Heading))[^\S\r\n]*\r?\n(.*?)(?=^#{1,3} |\z)").Groups[1].Value
    }
    if ($content -cnotmatch ('(?<!!)\[[^\]\r\n]+\]\(' + [regex]::Escape($link.Target) + '(#[^)\s]*)?\)')) {
      Fail "Copilot settings register R1: docs/$($link.Path) is missing the register link at '$location'"
    }
  }
  $csrValues = @(if ($csrTables.ContainsKey('Copilot settings register: values')) { $csrTables['Copilot settings register: values'] })
  $csrRationale = @(if ($csrTables.ContainsKey('Copilot settings register: rationale')) { $csrTables['Copilot settings register: rationale'] })
  $csrClassOf = @{}
  foreach ($v in $csrValues) {
    $name = $v['Setting']
    $class = $v['Class']
    if ($name) { $csrClassOf[$name] = $class }
    # R3: value class
    if ($class -and $class -cnotin $csrClasses) { Fail "Copilot settings register R3: '$name' has the class '$class' (one of: $($csrClasses -join ', '))" }
    # R4: stage cells
    $stageCells = @($csrStages | ForEach-Object { [string]$v[$_] })
    if ($class -cin $csrValueClasses) {
      for ($k = 0; $k -lt $csrStages.Count; $k++) {
        if ($stageCells[$k] -cin @('Fixed', 'Linked', '—')) { Fail "Copilot settings register R4: '$name' ($class) has '$($stageCells[$k])' as its $($csrStages[$k]) value" }
      }
      if ($stageCells[0] -ceq 'Same') { Fail "Copilot settings register R4: '$name' has 'Same' as its Foundation value (no earlier stage to repeat)" }
    }
    elseif ($class -ceq 'Fixed by Microsoft' -or $class -ceq 'Linked elsewhere') {
      $word = if ($class -ceq 'Fixed by Microsoft') { 'Fixed' } else { 'Linked' }
      for ($k = 0; $k -lt $csrStages.Count; $k++) {
        if ($stageCells[$k] -cne $word) { Fail "Copilot settings register R4: '$name' ($class) has '$($stageCells[$k])' as its $($csrStages[$k]) value ('$word' required)" }
      }
      if ($class -ceq 'Linked elsewhere' -and [string]$v['Path or policy'] -notmatch '\]\([^)]+\)|(^|[^\w&])#\d+\b') { Fail "Copilot settings register R4: '$name' (Linked elsewhere) has no Markdown link or issue reference in 'Path or policy'" }
    }
    # R5: sources and verification date
    if ($v['Sources'] -and $v['Sources'] -notmatch '\[S-\d{3,}\]') { Fail "Copilot settings register R5: '$name' cites no [S-nnn] source" }
    if ($v['Status'] -and $v['Status'] -notmatch '\b\d{4}-\d{2}-\d{2}\b') { Fail "Copilot settings register R5: '$name' has no YYYY-MM-DD date in Status" }
  }
  # R6: both tables list the same settings once; approvers and fixed texts
  $csrSettingSets = @{ 'values' = @($csrValues | ForEach-Object { $_['Setting'] }); 'rationale' = @($csrRationale | ForEach-Object { $_['Setting'] }) }
  foreach ($t in $csrSettingSets.Keys) {
    foreach ($g in @($csrSettingSets[$t] | Where-Object { $_ } | Group-Object -CaseSensitive | Where-Object Count -gt 1)) { Fail "Copilot settings register R6: '$($g.Name)' appears $($g.Count) times in the $t table" }
  }
  if ($csrValues.Count -and $csrRationale.Count) {
    foreach ($n in @($csrSettingSets['values'] | Select-Object -Unique)) { if ($n -and $n -cnotin $csrSettingSets['rationale']) { Fail "Copilot settings register R6: '$n' is in the values table but not the rationale table" } }
    foreach ($n in @($csrSettingSets['rationale'] | Select-Object -Unique)) { if ($n -and $n -cnotin $csrSettingSets['values']) { Fail "Copilot settings register R6: '$n' is in the rationale table but not the values table" } }
  }
  foreach ($v in $csrRationale) {
    $name = $v['Setting']
    $approver = $v['Approver']
    $class = if ($name -and $csrClassOf.ContainsKey($name)) { $csrClassOf[$name] } else { $null }
    if ($approver -and $approver -cnotin $csrApprovers) { Fail "Copilot settings register R6: '$name' has the approver '$approver' (AI council, platform owner, or none)" }
    if ($class -and $csrFixedDeviate.ContainsKey($class)) {
      if ($approver -and $approver -cne 'none') { Fail "Copilot settings register R6: '$name' ($class) has the approver '$approver' ('none' required)" }
      $dw = ([string]$v['Deviate when']).TrimEnd('.')
      if ($dw -and $dw -cne $csrFixedDeviate[$class]) { Fail "Copilot settings register R6: '$name' ($class) has 'Deviate when' '$($v['Deviate when'])' ('$($csrFixedDeviate[$class])' required)" }
    }
    elseif ($class -and $approver -ceq 'none') { Fail "Copilot settings register R6: '$name' ($class) has the approver 'none', which only Fixed by Microsoft and Linked elsewhere rows use" }
  }
  # R7: one revalidation checkbox per setting, starting with the setting name and a colon
  $csrNames = @($csrSettingSets['values'] + $csrSettingSets['rationale'] | Where-Object { $_ } | Select-Object -Unique)
  if ($csrNames.Count) {
    $rv = Read-Text (Join-Path $appendix 'revalidation-checklist.md')
    $rvm = if ($rv) { [regex]::Match($rv, '(?m)^## Copilot settings register items\s*\r?$') } else { $null }
    if (-not $rvm -or -not $rvm.Success) { Fail "Copilot settings register R7: revalidation-checklist.md has no '## Copilot settings register items' section for the $($csrNames.Count) settings" }
    else {
      $rest7 = $rv.Substring($rvm.Index + $rvm.Length)
      $nx7 = [regex]::Match($rest7, '(?m)^#{1,2} ')
      $sec7 = if ($nx7.Success) { $rest7.Substring(0, $nx7.Index) } else { $rest7 }
      $boxes = @([regex]::Matches($sec7, '(?m)^- \[[ xX]\] (.*?)\r?$') | ForEach-Object { $_.Groups[1].Value })
      foreach ($n in $csrNames) {
        $c7 = @($boxes | Where-Object { $_.StartsWith("${n}:", [System.StringComparison]::Ordinal) }).Count
        if ($c7 -ne 1) { Fail "Copilot settings register R7: '$n' has $c7 checkboxes starting with '${n}:' under '## Copilot settings register items' (exactly one)" }
      }
    }
  }
}

# ---------- Teams policy register (specs/035-teams-meeting-policy-baseline) ----------
# Reads the page's three tables and the revalidation checklist; each failure names its check (T1 to T5) and the setting.
$tprPath = Join-Path $docs '05-security-compliance-responsible-ai/teams-meeting-policy-baseline.md'
$tpr = Read-Text $tprPath
if (-not $tpr) { Fail 'Teams policy register T1: docs/05-security-compliance-responsible-ai/teams-meeting-policy-baseline.md is missing' }
else {
  $tprSettings = @('Meeting Copilot', 'Meeting transcription', 'Meeting recording', 'Intelligent recap',
    'Recording, transcript and summary expiry', 'Meeting participant agreement', 'Event recording', 'Event transcription',
    'Calling Copilot', 'Call transcription', 'Call recording', 'Call recording consent', 'Sensitive meeting template',
    'Facilitator', 'AI-generated meeting notes', 'Copilot custom dictionary')
  $tprSpecs = [ordered]@{
    'Teams policy register: values'        = @('Setting', 'Microsoft default', 'General workforce', 'Works council or regulated regions', 'Sensitive roles', 'Stages')
    'Teams policy register: configuration' = @('Setting', 'Admin center path', 'PowerShell', 'Role', 'License', 'Status', 'Sources')
    'Teams policy register: rationale'     = @('Setting', 'Why', 'Trade-off', 'Deviate when', 'Approver', 'Privacy and retention')
  }
  foreach ($h in $tprSpecs.Keys) {
    $label = $h -replace '^.*: '
    $want = $tprSpecs[$h]
    $tb = Get-SectionTable $tpr $h -SingleTable
    if ($null -eq $tb -or $null -eq $tb.Header) { Fail "Teams policy register T1: the page must have exactly one '### $h' heading, with exactly one well-formed table under it"; continue }
    if (($tb.Header -join '|') -cne ($want -join '|')) { Fail "Teams policy register T1: the table under '### $h' has the columns '$($tb.Header -join ' | ')' (required: '$($want -join ' | ')')"; continue }
    $names = [System.Collections.Generic.List[string]]::new()
    foreach ($cells in $tb.Rows) {
      $name = if ($cells.Count -gt 0 -and $cells[0]) { $cells[0] } else { '(unnamed row)' }
      $names.Add($name)
      # T2: every row is complete
      if ($cells.Count -ne $want.Count) { Fail "Teams policy register T2: '$name' has $($cells.Count) cells in the $label table ($($want.Count) required)" }
      $v = @{}
      for ($k = 0; $k -lt $want.Count; $k++) {
        $v[$want[$k]] = if ($k -lt $cells.Count) { $cells[$k] } else { '' }
        if ($k -lt $cells.Count -and [string]::IsNullOrWhiteSpace($cells[$k])) { Fail "Teams policy register T2: '$name' has an empty '$($want[$k])' cell in the $label table" }
      }
      # T4: dated status and source per configuration row; fixed approver per rationale row
      if ($label -ceq 'configuration') {
        if ($v['Status'] -and $v['Status'] -notmatch '\b\d{4}-\d{2}-\d{2}\b') { Fail "Teams policy register T4: '$name' has no YYYY-MM-DD date in Status" }
        if ($v['Sources'] -and $v['Sources'] -notmatch '\[S-\d{3,}\]') { Fail "Teams policy register T4: '$name' cites no [S-nnn] source" }
      }
      elseif ($label -ceq 'rationale') {
        $approver = if ($name -ceq 'Copilot custom dictionary') { 'none' } else { 'AI council' }
        if ($v['Approver'] -and $v['Approver'] -cne $approver) { Fail "Teams policy register T4: '$name' has the approver '$($v['Approver'])' ('$approver' required)" }
      }
    }
    # T3: each setting exactly once per table, and no others
    foreach ($n in $tprSettings) {
      $c = @($names | Where-Object { $_ -ceq $n }).Count
      if ($c -ne 1) { Fail "Teams policy register T3: '$n' appears $c times in the $label table (exactly one)" }
    }
    foreach ($n in @($names | Select-Object -Unique)) { if ($n -cnotin $tprSettings) { Fail "Teams policy register T3: '$n' in the $label table isn't a register setting" } }
  }
  # T5: one revalidation checkbox per setting, starting with the setting name and a colon
  $tprItems = [regex]::Match([string](Read-Text (Join-Path $appendix 'revalidation-checklist.md')), '(?ms)^## Teams policy register items[^\S\r\n]*\r?\n(.*?)(?=^#{1,2} |\z)')
  if (-not $tprItems.Success) { Fail "Teams policy register T5: revalidation-checklist.md has no '## Teams policy register items' section" }
  else {
    $tprBoxes = @([regex]::Matches($tprItems.Groups[1].Value, '(?m)^- \[[ xX]\] (.*?)\r?$') | ForEach-Object { $_.Groups[1].Value })
    foreach ($n in $tprSettings) {
      $c = @($tprBoxes | Where-Object { $_.StartsWith("${n}:", [System.StringComparison]::Ordinal) }).Count
      if ($c -ne 1) { Fail "Teams policy register T5: '$n' has $c checkboxes starting with '${n}:' under '## Teams policy register items' (exactly one)" }
    }
  }
  # T5: pages that depend on the register link to it, and the works council section links to the employee message (exact anchor)
  $tprInboundLinks = @(
    @{ Path = '05-security-compliance-responsible-ai/index.md'; Heading = 'Security reading path'; Target = './teams-meeting-policy-baseline.md' }
    @{ Path = '05-security-compliance-responsible-ai/copilot-settings-baseline.md'; Heading = 'Copilot settings register: values'; Row = 'Copilot in Teams meetings'; Target = './teams-meeting-policy-baseline.md' }
    @{ Path = '05-security-compliance-responsible-ai/compliance-and-privacy.md'; Heading = 'Compliance obligations and evidence'; Target = './teams-meeting-policy-baseline.md' }
    @{ Path = '07-adoption-change/communication-templates.md'; Heading = 'Communication templates: Copilot in meetings and calls'; Target = '../05-security-compliance-responsible-ai/teams-meeting-policy-baseline.md' }
    @{ Path = '07-adoption-change/change-management.md'; Heading = 'Change management: employee representatives and works councils'; Target = './communication-templates.md#communication-templates-copilot-in-meetings-and-calls'; Exact = $true }
  )
  foreach ($link in $tprInboundLinks) {
    $page = Read-Text (Join-Path $docs $link.Path)
    $location = $link.Heading
    if ($link.ContainsKey('Row')) {
      $location = "$location / $($link.Row)"
      $content = @(Get-TableRows $page $link.Heading | Where-Object { $_[0] -ceq $link.Row } | ForEach-Object { $_ -join '|' }) -join "`n"
    }
    else {
      $content = [regex]::Match([string]$page, "(?ms)^### $([regex]::Escape($link.Heading))[^\S\r\n]*\r?\n(.*?)(?=^#{1,3} |\z)").Groups[1].Value
    }
    $fragment = if ($link.ContainsKey('Exact')) { '' } else { '(#[^)\s]*)?' }
    if ($content -cnotmatch ('(?<!!)\[[^\]\r\n]+\]\(' + [regex]::Escape($link.Target) + $fragment + '\)')) {
      Fail "Teams policy register T5: docs/$($link.Path) is missing the link to '$($link.Target)' at '$location'"
    }
  }
}

# ---------- Identity baseline (specs/028-identity-baseline) ----------
$identity = Read-Text (Join-Path $docs '05-security-compliance-responsible-ai/identity-baseline.md')
$policies = Get-SectionTable $identity 'Reference Conditional Access policies'
$byPolicy = @{}
$policyColumns = 'Policy', 'Assignments', 'Exclusions', 'Resources', 'Conditions', 'Grant', 'Session',
  'Foundation', 'Controlled pilot', 'Production', 'Scale', 'License', 'E3 fallback', 'Status and date', 'Sources'
if (-not $identity) { Fail 'Identity I1: identity-baseline.md is missing' }
elseif (-not $policies -or ($policies.Header -join '|') -cne ($policyColumns -join '|')) {
  Fail 'Identity I1: missing Reference Conditional Access policies heading or incorrect table header'
}
else {
  if ($identity -notmatch '(?m)^### Recommendation rationale\s*$') { Fail 'Identity I1: missing Recommendation rationale' }
  foreach ($row in $policies.Rows) {
    $name = $row[0].Trim('`') -replace '^<prefix>-', ''
    if ($row.Count -ne $policyColumns.Count -or ($row -contains '')) { Fail "Identity I1: $name has missing or extra fields"; continue }
    if ($row[0] -cnotmatch '^`<prefix>-[^`]+`$') { Fail "Identity I1: invalid policy name $($row[0])" }
    if ($byPolicy.ContainsKey($name)) { Fail "Identity I1: duplicate policy $name" }
    $byPolicy[$name] = $row
    foreach ($state in $row[7..10]) {
      if ($state -cnotin 'Report-only', 'On', 'Not created') { Fail "Identity I1: $name has invalid stage state '$state'" }
    }
    $date = [datetime]::MinValue
    if ($row[13] -notmatch '^(Verified|Preview|Limited) (\d{4}-\d\d-\d\d)$' -or
        -not [datetime]::TryParseExact($Matches[2], 'yyyy-MM-dd', $null, 'None', [ref]$date)) { Fail "Identity I1: $name needs dated status" }
    if ($row[14] -notmatch '\[(S-\d{3,})\]' -or -not $sourceIds.ContainsKey($Matches[1])) { Fail "Identity I1: $name needs a registered source" }
  }

  $emergency = '`<emergency-access-accounts>`'
  $external = 'All guests and external users'
  # Compare the six configuration fields, not explanatory prose or citations.
  $deviceScopes = @{
    'Copilot-MFA-Device' = '`<copilot-and-cowork-users>` by wave', $emergency, 'Office 365 app group plus Weave / M365 Host App by ID', 'Any platform and location', 'Require all the selected controls: MFA and compliant device', 'None (default lifetime)'
    'Admins-AllResources-PhishResistantMFA-Device' = 'Matrix and recommended roles plus `<admins>`', $emergency, 'All resources', 'Any', 'Require all the selected controls: phishing-resistant MFA strength and compliant device', 'None (default lifetime)'
  }
  $riskScopes = @{
    'Users-SignInRisk' = 'All users', $emergency, 'All resources', 'Medium and High sign-in risk', 'MFA strength', 'Every time'
    'Internal-UserRisk' = 'All users', "$emergency; $external", 'All resources', 'High user risk', 'Require risk remediation (MFA strength)', 'Every time (automatic)'
    'External-UserRisk' = $external, $emergency, 'All resources', 'High user risk', 'Block', 'None (blocked)'
  }
  $humanScopes = $deviceScopes + $riskScopes
  $approvalBlock = 'Agents-AllResources-BlockUnapproved'
  $riskBlock = 'Agents-AllResources-BlockHighRisk'
  $accountBlock = 'AgentUsers-AllResources-BlockRisk'
  $agentSubjects = @{
    $approvalBlock = 'All agent identities'
    $riskBlock = 'All agent identities including approved'
    $accountBlock = 'All agent users'
  }
  foreach ($name in (@('Exception-<name>') + $humanScopes.Keys + $agentSubjects.Keys)) {
    if (-not $byPolicy.ContainsKey($name)) { Fail "Identity I1: missing policy $name"; continue }
    $policy = $byPolicy[$name]
    if ($name -eq 'Exception-<name>' -and $policy[2] -ne $emergency) {
      Fail "Identity I1: $name must exclude $emergency"
    }
    if ($humanScopes.ContainsKey($name)) {
      $isRisk = $riskScopes.ContainsKey($name)
      foreach ($i in 1..6) {
        $value = $policy[$i]
        if ($i -eq 3 -and $name -eq 'Copilot-MFA-Device') {
          $value = $value -replace '; \[[^\]]+\]\(#verify-the-resource-and-impact\)$', ''
        }
        if (!$isRisk -and $i -eq 6 -and $value -match '^None \((?:retain )?default lifetime\b[^)]*\)$') {
          $value = 'None (default lifetime)'
        }
        if ($value -ne $humanScopes[$name][$i - 1]) { Fail "Identity I1: $name has incorrect $($policyColumns[$i])" }
      }
      $license = if ($isRisk) { 'P2 (E5)' } else { 'P1 (E3/E5)' }
      $fallback = if ($isRisk) { 'Not created; weekly review' } else { 'Same' }
      if ($policy[11] -ne $license -or $policy[12] -ne $fallback) {
        Fail "Identity I1: $name requires License '$license' and E3 fallback '$fallback'"
      }
    }

    # I2: stage columns describe licensed tenants; the fallback takes precedence.
    $stages = 'Report-only', 'On', 'On', 'On'
    if ($name -eq $accountBlock) { $stages[1] = 'Report-only' }
    if ($name -eq 'Exception-<name>') { $stages = @('Not created') * 4 }
    foreach ($i in 7..10) {
      if ($policy[$i] -ne $stages[$i - 7]) { Fail "Identity I2: $name must be $($stages[$i - 7]) at $($policyColumns[$i])" }
    }
    if (-not $agentSubjects.ContainsKey($name)) { continue }
    if ($policy[1] -ne $agentSubjects[$name] -or $policy[3] -ne 'All resources' -or $policy[5] -ne 'Block') {
      Fail "Identity I2: $name must block $($agentSubjects[$name]) on all resources"
    }
    if ($name -eq $approvalBlock) {
      if ($policy[2] -ne '`<approved-agents-or-blueprints>` only while BlockHighRisk is On' -or $policy[4] -ne 'Any risk') {
        Fail "Identity I2: $name must block at any risk and allow exclusions only while BlockHighRisk is On"
      }
      if ($policy[11] -ne 'E7 or Agent 365 with P1 (E3/E5)' -or
          $policy[12] -ne 'Not created without Agent 365; with Agent 365 but no P2: no exclusions') {
        Fail "Identity I2: $name needs Agent 365 on E3 and no exclusions without risk licensing"
      }
    }
    else {
      $condition = if ($name -eq $riskBlock) { 'High agent risk' } else { 'Medium and High agent risk' }
      $fallback = if ($name -eq $riskBlock) { 'Not created; no approval exclusions' } else { 'Not created; no agent users' }
      if ($policy[2] -notmatch '^None \([^)]+\)$' -or $policy[4] -ne $condition) {
        Fail "Identity I2: $name must cover $condition without exclusions"
      }
      if ($policy[11] -ne 'E7 or Agent 365 with P2 (E5)' -or $policy[12] -ne $fallback) {
        Fail "Identity I2: $name needs agent risk licensing and E3 fallback '$fallback'"
      }
    }
  }
}

# I3: resolve references only against complete, uniquely keyed rows in the owning section.
function Get-IdentityRows($table, [string]$heading, [string]$columns) {
  $index = @{}
  if (-not $table -or ($table.Header -join '|') -cne $columns -or !$table.Rows.Count) {
    Fail "Identity I3: missing or invalid table under '$heading'"
    return $index
  }
  foreach ($row in $table.Rows) {
    $key = $row[0]
    if ($row.Count -ne $table.Header.Count -or $row -contains '') {
      Fail "Identity I3: incomplete or malformed '$key' row in $heading"; continue
    }
    if ($index.ContainsKey($key)) { Fail "Identity I3: duplicate '$key' in $heading" }
    if ($table.Header[-1] -eq 'Sources' -and $row[-1] -notmatch '\[S-\d{3,}\]') {
      Fail "Identity I3: '$key' needs a source in $heading"
    }
    $index[$key] = $row
  }
  return $index
}

$pim = Get-SectionTable $identity 'Privileged Identity Management'
$consent = Get-SectionTable $identity 'Consent and evidence'
$profiles = Get-IdentityRows $pim 'Privileged Identity Management' 'Profile|Assignment and expiry|Maximum activation|MFA on every activation|Business justification on every activation|Approval|Access review|E3 without PIM'
$settings = Get-IdentityRows $consent 'Consent and evidence' 'Setting|North Star value|Admin task|Sources'
$operations = Get-IdentityRows (Get-SectionTable $identity 'Admin tasks') 'Admin tasks' 'Operation|Least-privileged role|Read-only scope|Escalation or boundary|Profile|E3 without PIM|Rationale|Sources'
$rationale = Get-IdentityRows (Get-SectionTable $identity 'Recommendation rationale') 'Recommendation rationale' 'Key|Enterprise reason|Trade-off|When to deviate and who approves'

foreach ($key in 'Standard', 'Group', 'Restricted') {
  if (!$profiles.ContainsKey($key)) { Fail "Identity I3: missing PIM profile '$key'"; continue }
  $profile = $profiles[$key]
  $assignment = if ($key -eq 'Group') { 'Eligible membership only, 12 months' } else { 'Eligible only, 12 months' }
  if ($profile[1] -ne $assignment -or $profile[6] -ne 'Quarterly') { Fail "Identity I3: check eligibility and review for $key" }
  if ($profile[3] -ne 'Required') { Fail "Identity I3: $key must require MFA on every activation" }
  if ($profile[4] -ne 'Required') { Fail "Identity I3: $key must require business justification on every activation" }
  if ($key -eq 'Restricted') {
    if ($profile[2] -ne '1 hour' -or $profile[5] -notmatch 'Independent.*<pim-approvers>.*never the requester' -or
        $profile[7] -ne 'Privileged Role Administrator: Named; Global Administrator: Blocked') {
      Fail 'Identity I3: Restricted needs independent approval, one hour and the split E3 fallback'
    }
  }
  elseif ($profile[2] -ne '4 hours' -or $profile[5] -ne 'None' -or $profile[7] -notmatch '^Named( membership)?$') {
    Fail "Identity I3: check activation and E3 fallback for $key"
  }
}

# FR-009: check operation subjects, not incidental mentions in the other columns.
$taskAreas = [ordered]@{
  'Copilot settings' = '^(?=.*\bCopilot\b).*\bsettings\b'
  'Cowork spending policies' = '^(?=.*\bCowork\b).*\bspending polic(?:y|ies)\b'
  'Agent 365 settings' = '^(?=.*\bAgent 365\b).*\bsettings\b'
  'Agent management' = '\bagent owners?\b|\b(?:approve|block|assign|manage)\b.*\bagents?\b(?! 365)'
  'Plugins' = '\bplugins?\b'
  'Skills' = '\bskills?\b'
  'MCP servers' = '\bMCP servers?\b'
  'Copilot connectors' = '\bconnectors?\b'
  'Copilot DLP' = '^(?=.*\bCopilot\b).*\b(?:DLP|data loss prevention)\b'
  'Teams policies for Copilot' = '^(?=.*\bTeams\b)(?=.*\bCopilot\b).*\bpolic(?:y|ies)\b'
  'Cloud Policy' = '\bCloud Polic(?:y|ies)\b'
  'Conditional Access including agents' = '^(?=.*\bagents?\b).*\bConditional Access\b'
  'ID Protection' = '\bID Protection\b'
  'Agent risk' = '\bagent risk\b|\brisky agents?\b'
  'User consent' = '\buser consent\b'
  'Admin consent workflow' = '^(?=.*\bworkflow\b).*\badmin consent\b'
}
foreach ($area in $taskAreas.Keys) {
  if ($operations.Count -and -not ($operations.Keys -match $taskAreas[$area])) {
    Fail "Identity I3: missing admin task area: $area"
  }
}
if ($operations.Count -and -not ($operations.Values | Where-Object { $_[1] -match '\bReader$' -and $_[0] -match '\b(review|inspect|audit|read[- ]only)\b' })) {
  Fail 'Identity I3: missing admin task area: Read-only review'
}

foreach ($row in $operations.Values) {
  $expected = switch ($row[1]) {
    'Global Administrator' { 'Restricted' }
    'Privileged Role Administrator' { 'Restricted' }
    'Data Security AI Admin via Data Security AI Admins' { 'Group' }
    default { 'Standard' }
  }
  if ($row[4] -ne $expected -or ($profiles.Count -and !$profiles.ContainsKey($row[4]))) {
    Fail "Identity I3: '$($row[0])' references profile '$($row[4])', expected $expected"
  }
  $fallback = if ($row[1] -eq 'Global Administrator') { '^Blocked$' } else { '^Named(; manual review only)?$' }
  if ($row[5] -notmatch $fallback) { Fail "Identity I3: incorrect E3 fallback for '$($row[0])'" }
}

$includeSet = Get-SectionTable $identity 'User consent include condition set' -SingleTable
if (!$includeSet -or ($includeSet.Header -join '|') -cne 'permissionType|permissionClassification|clientApplicationsFromVerifiedPublisherOnly' -or
    $includeSet.Rows.Count -ne 1 -or ($includeSet.Rows[0] -join '|') -cne 'delegated|low|true') {
  Fail 'Identity I3: user consent requires one include condition set with permissionType=delegated, permissionClassification=low and clientApplicationsFromVerifiedPublisherOnly=true'
}

$consentValues = @{
  'Permission classification' = '^Low only.*delegated'
  'User consent' = '^Verified publisher AND low-impact delegated permissions only$'
  'Admin consent workflow' = '^On$'
  'Reviewers' = '<consent-reviewers>.*platform owner and security and compliance reviewer'
  'Email notifications' = '^On$'
  'Expiry reminders' = '^On$'
  'Request expiry' = '^14 days$'
  'Ordinary grant' = '^Designated Cloud Application Administrator after tier approval$'
  'Graph application grant' = '^Designated Global Administrator after prior AI council approval$'
}
foreach ($key in $consentValues.Keys) {
  if ($settings.Count -and (!$settings.ContainsKey($key) -or $settings[$key][1] -notmatch $consentValues[$key])) {
    Fail "Identity I3: missing or incorrect consent setting '$key'"
  }
}
foreach ($row in $settings.Values) {
  if (!$operations.ContainsKey($row[2])) { Fail "Identity I3: '$($row[0])' references unknown admin task '$($row[2])'"; continue }
  $role = switch ($row[0]) {
    'Permission classification' { 'Cloud Application Administrator' }
    'User consent' { 'Privileged Role Administrator' }
    'Ordinary grant' { 'Cloud Application Administrator' }
    default { 'Global Administrator' }
  }
  if ($operations[$row[2]][1] -ne $role -or ($row[0] -match ' grant$') -ne ($row[2] -match '^Grant ')) {
    Fail "Identity I3: '$($row[0])' needs the corresponding $role task"
  }
}
if ($consent) {
  $evidence = ($consent.Body -split "`r?`n" -match '^- \[ \] ') -join ' '
  foreach ($field in 'request owner', 'publisher', 'verification status', 'delegated', 'application permissions',
    'need for each scope', 'least privilege', 'data classification', 'residency', 'DLP', 'oversharing', 'responsible AI',
    'risk tier', 'decision owner', 'prior AI council approval', 'grant evidence', 'audit location', 'revocation owner') {
    if ($evidence -notmatch "\b$field\b") { Fail "Identity I3: consent checklist missing '$field'" }
  }
}

# Policy diagrams and rationale use short keys; task rows name their shared rationale explicitly.
$keys = foreach ($name in $byPolicy.Keys) {
  $name -replace '^(Agents|AgentUsers)-AllResources-', '' -replace '^(Admins|Exception)-.*$', '$1'
}
$taskKeys = foreach ($row in $operations.Values) { $row[6] }
# Shared and standalone settings have no policy or profile row of their own.
$settingRationaleKeys = @(
  'Copilot-MFA-Device: MFA grant'
  'Admins: phishing-resistant MFA grant'
  'Copilot and admin device grant'
  'Copilot and admin sessions'
  'Copilot, admin and exception policies: E3 fallback'
  'Human emergency exclusions'
  'Users-SignInRisk: Every time'
  'Internal-UserRisk: automatic Every time'
  'Human risk policies: E3 without P2'
  'Agent approval and risk blocks: E3 fallback'
  'Block policies: sessions'
  'Human and app-only policies: rollout'
  'Agent-user policy: rollout'
  'Restricted: independent approval'
  'PIM: eligible only'
  'PIM: 12-month eligibility'
  'PIM: MFA on every activation'
  'PIM: justification on every activation'
  'Quarterly review and Named fallback'
  'E3 without PIM: blocked Global Administrator tasks'
  'Recovery accounts'
)
$requiredKeys = @($keys) + @($taskKeys) + $profiles.Keys + $settings.Keys + $settingRationaleKeys
foreach ($key in ($requiredKeys | Sort-Object -Unique)) {
  if ($rationale.Count -and !$rationale.ContainsKey($key)) { Fail "Identity I3: missing recommendation rationale for '$key'" }
}

# I4: require navigation at the point of use, not just in the page's related links.
function Assert-IdentityLink([string]$text, [string]$location, [string]$target) {
  if ($text -cnotmatch "(?<!!)\[[^\]\r\n]+\]\($([regex]::Escape($target))\)") {
    Fail "Identity I4: missing link to $target in $location"
  }
}
$securitySection = '05-security-compliance-responsible-ai'
$overview = Read-Text (Join-Path $docs "$securitySection/identity-and-access.md")
$securityIndex = Read-Text (Join-Path $docs "$securitySection/index.md")
$controls = Read-Text (Join-Path $docs "$securitySection/control-baseline.md")
$extensions = Read-Text (Join-Path $docs '06-extensibility/connectors-and-actions.md')
$runbook = Read-Text (Join-Path $docs '08-integration-workflows/identity-runbook.md')
$policyLink = 'identity-baseline.md#reference-conditional-access-policies'
$consentLink = "../$securitySection/identity-baseline.md#consent-and-evidence"
Assert-IdentityLink (Get-SectionBody $securityIndex 'Security reading path') 'Security reading path' "./$policyLink"
Assert-IdentityLink (Get-SectionBody $overview 'Conditional Access default for Copilot and Cowork') 'Identity overview policies' "./$policyLink"
Assert-IdentityLink (Get-SectionBody $overview 'Least-privileged administrative roles') 'Identity overview roles' './identity-baseline.md#admin-tasks'
Assert-IdentityLink (Get-SectionBody $extensions 'North Star MCP server hosting') 'MCP hosting' $consentLink
$connectorSteps = (Get-SectionBody $extensions 'Recommendations' '##') -split "`r?`n" -match '^\d+\. .*connector'
Assert-IdentityLink ($connectorSteps -join "`n") 'Connector recommendations' $consentLink
Assert-IdentityLink (Get-SectionBody $runbook 'Identity runbook: reference Conditional Access policies') 'Runbook policies' "../$securitySection/$policyLink"

$controlTable = Get-SectionTable $controls 'Control baseline table'
$readiness = Get-SectionTable $runbook 'Identity runbook: readiness checklist'
foreach ($check in 'Multifactor authentication', 'User consent') {
  $row = if ($controlTable) { foreach ($r in $controlTable.Rows) {
    if ($r.Count -ge 3 -and $r[0] -eq 'Identity and access' -and $r[1].StartsWith($check)) { $r[2] }
  } }
  $link = if ($check -eq 'User consent') { './identity-baseline.md' } else { "./$policyLink" }
  Assert-IdentityLink ($row -join ' ') "Identity control: $check" $link
}
foreach ($check in 'Human and admin policies', 'Cowork task', 'Delegated, app-only') {
  $row = if ($readiness) { foreach ($r in $readiness.Rows) {
    if ($r.Count -ge 5 -and $r[1].StartsWith($check)) { $r[4] }
  } }
  Assert-IdentityLink ($row -join ' ') "Runbook readiness: $check" "../$securitySection/$policyLink"
}
if ($overview -match '(?m)^\s*\|\s*(Task|Operation)\s*\|\s*Least-privileged role\s*\|') {
  Fail 'Identity I4: keep the role matrix out of identity-and-access.md'
}
if ($runbook -match '(?m)^\s*\|\s*Policy( name)?\s*\|\s*(Users or groups|Assignments)\s*\|') {
  Fail 'Identity I4: keep the policy table out of identity-runbook.md'
}
$identityAnchors = foreach ($match in [regex]::Matches([string]$identity, '(?m)^#{1,6} (.+)$')) {
  $match.Groups[1].Value.Trim().ToLowerInvariant() -replace '[^\w -]', '' -replace ' ', '-'
}

# ---------- Agent 365 settings register (specs/024-agent-365-settings-baseline) ----------
function Test-AgentRegisterKeys($actual, $expected, $check, $heading) {
  $missing = @($expected | Where-Object { $_ -cnotin $actual })
  $extra = @($actual | Where-Object { $_ -cnotin $expected })
  if ($missing.Count) { Fail "Agent 365 ${check}: $heading missing keys: $($missing -join ', ')" }
  if ($extra.Count) { Fail "Agent 365 ${check}: $heading unexpected keys: $($extra -join ', ')" }
}

function Test-AgentDate([string]$text) {
  $date = [regex]::Match($text, '\b\d{4}-\d{2}-\d{2}\b').Value
  $parsed = [datetime]::MinValue
  return [datetime]::TryParseExact($date, 'yyyy-MM-dd', [cultureinfo]::InvariantCulture, 'None', [ref]$parsed)
}

$agentPage = Read-Text (Join-Path $docs '04-governance-operating-model/agent-365-settings.md')
if (-not $agentPage) { Fail 'Agent 365 A1: docs/04-governance-operating-model/agent-365-settings.md is missing' }
else {
  # A1: require the nine built-in roles and all specialists named by the baseline prerequisites.
  $ranges = [ordered]@{ Settings = 'S', 13; Policies = 'P', 15; Requests = 'Q', 4; Actions = 'A', 10; Roles = 'R', 20 }
  $stages = 'Foundation', 'Controlled pilot', 'Production', 'Scale'
  $columns = @('Key', 'Name', 'Path', 'Options', 'Microsoft default') + $stages + @('Tier', 'Role', 'License', 'Status', 'Sources')
  $schemas = [ordered]@{}
  foreach ($name in $ranges.Keys) { $schemas[$name] = $columns }
  $schemas['Rationale'] = 'Key', 'Why', 'Trade-off', 'Deviate when', 'Deviation approver'
  $schemas['Prerequisites'] = 'Key', 'Portal', 'Prerequisite role', 'Setup', 'Lowest tier', 'Fallback'
  $schemas['Decisions'] = 'Key', 'Preconditions', 'Decision approver', 'Effect'
  $schemas['Permissions'] = 'Key', 'Insights', 'Registry', 'Settings', 'Manage', 'Holder', 'Assignment'

  $keys = @{}
  $values = @{}
  foreach ($name in $schemas.Keys) {
    $heading = "Agent 365: $name"
    $keys[$name] = @()
    $tb = Get-SectionTable $agentPage $heading -SingleTable
    $want = $schemas[$name]
    if (-not $tb -or -not $tb.Header) { Fail "Agent 365 A1: expected one Markdown table under '### $heading'"; continue }
    if (($tb.Header -join '|') -cne ($want -join '|')) { Fail "Agent 365 A1: '$heading' requires columns '$($want -join ' | ')'"; continue }
    if (-not $tb.Rows.Count) { Fail "Agent 365 A1: '$heading' has no rows" }
    $isValues = $ranges.Contains($name)
    foreach ($cells in $tb.Rows) {
      $key = $cells[0]
      if ($cells.Count -ne $want.Count) { Fail "Agent 365 A1: '$heading' $key has $($cells.Count) cells, expected $($want.Count)"; continue }
      $row = @{}
      for ($i = 0; $i -lt $want.Count; $i++) {
        if (-not $cells[$i]) { Fail "Agent 365 A1: '$heading' $key has an empty '$($want[$i])' cell" }
        $row[$want[$i]] = $cells[$i]
      }
      if ($key -cin $keys[$name]) {
        $check = if ($isValues) { 'A1' } else { 'A2' }
        Fail "Agent 365 ${check}: duplicate key '$key' in '$heading'"
        continue
      }
      $keys[$name] += $key
      if ($isValues) { $values[$key] = $row }
    }
    if ($isValues) {
      $prefix, $count = $ranges[$name]
      $required = @(1..$count | ForEach-Object { '{0}{1:00}' -f $prefix, $_ })
      if ($name -eq 'Roles') {
        $required += @($keys[$name] -cmatch '^R[1-9][0-9]$' | Where-Object { $_ -cnotin $required })
      }
      Test-AgentRegisterKeys $keys[$name] $required A1 $heading
    }
  }

  # A2: compare both directions so an orphan cannot replace a missing record.
  Test-AgentRegisterKeys $keys.Rationale $values.Keys A2 Rationale
  Test-AgentRegisterKeys $keys.Prerequisites $keys.Policies A2 Prerequisites
  Test-AgentRegisterKeys $keys.Decisions ($keys.Requests + $keys.Actions) A2 Decisions
  Test-AgentRegisterKeys $keys.Permissions $keys.Roles A2 Permissions

  # A3: only checkboxes in the Agent 365 section count.
  $checklist = Read-Text (Join-Path $appendix 'revalidation-checklist.md')
  $section = 'Agent 365 settings register items'
  $lines = $checklist -split "`r?`n"
  if (@($lines -ceq "## $section").Count -ne 1) { Fail "Agent 365 A3: revalidation-checklist.md needs one '## $section'" }
  $items = Get-Block $lines $section
  $boxes = @{}
  foreach ($line in ($items -split "`n")) {
    if ($line -notmatch '^- \[[ xX]\] (.*)$') { continue }
    if ($Matches[1] -cnotmatch '^([A-Z][0-9]{2}):\s*(.*)$') { Fail "Agent 365 A3: expected KEY: under '$section': $line"; continue }
    $key = $Matches[1]
    if ($boxes.ContainsKey($key)) { Fail "Agent 365 A3: duplicate checkbox for $key under '$section'" }
    $boxes[$key] = $Matches[2]
  }
  Test-AgentRegisterKeys $boxes.Keys $values.Keys A3 $section
  foreach ($key in $values.Keys) {
    $row = $values[$key]
    foreach ($stage in $stages) {
      $value = $row[$stage] -replace '[*_`]', ''
      if ($stage -eq 'Foundation' -and $value -match '^\[?Same\b') { Fail "Agent 365 A3: $key cannot start with Same at Foundation" }
      if ($value -match '^\[?Linked\b' -and $value -notmatch '(?<!!)\[[^]]+\]\([^\s)]+\)') {
        Fail "Agent 365 A3: $key needs a link for Linked at $stage"
      }
    }
    $citations = [regex]::Matches($row.Sources, '\[(S-\d{3,})\]')
    if (-not $citations.Count) { Fail "Agent 365 A3: $key needs a [S-nnn] source" }
    foreach ($citation in $citations) {
      if (-not $sourceIds.ContainsKey($citation.Groups[1].Value)) { Fail "Agent 365 A3: $key cites unknown source $citation" }
    }
    if ($row.Status -notmatch '\b(GA|generally available|preview|Frontier|rolling out|Unverified)\b' -or -not (Test-AgentDate $row.Status)) {
      Fail "Agent 365 A3: $key needs a dated Status"
    }
    if ($row['Microsoft default'] -match 'not stated on Learn' -and -not (Test-AgentDate $row['Microsoft default'])) {
      Fail "Agent 365 A3: $key needs a date for 'not stated on Learn'"
    }
    foreach ($field in 'License', 'Status') {
      $cell = $row[$field] -replace '[*_`]', ''
      if ($cell -notmatch '\bUnverified\b') { continue }
      if ($cell -notmatch '^Unverified \(\d{4}-\d{2}-\d{2}\);\s*Check:\s*[^;\s].*?;\s*Fallback:\s*[^;\s]' -or -not (Test-AgentDate $cell)) {
        Fail "Agent 365 A3: $key $field needs 'Unverified (YYYY-MM-DD); Check: …; Fallback: …'"
      }
      if ($boxes[$key] -notmatch "\b$field\b") { Fail "Agent 365 A3: $key checkbox must name the unverified $field" }
    }
  }
}

# ---------- SharePoint oversharing controls (specs/030-sharepoint-oversharing-controls) ----------
function Test-OversharingKeySet([string]$check, [string[]]$expected, [string[]]$actual) {
  foreach ($key in $expected) {
    if ($key -cnotin $actual) { Fail "${check}: missing '$key'" }
  }
  foreach ($group in ($actual | Group-Object -CaseSensitive)) {
    if ($group.Name -cnotin $expected) { Fail "${check}: unexpected '$($group.Name)'" }
    if ($group.Count -gt 1) { Fail "${check}: duplicate '$($group.Name)'" }
  }
}

$oversharing = Read-Text (Join-Path $docs '05-security-compliance-responsible-ai/sharepoint-oversharing-controls.md')
if (-not $oversharing) { Fail 'SharePoint O1-O3: sharepoint-oversharing-controls.md is missing' }
else {
  $lifecycle = @('Site ownership', 'Inactive sites', 'Site attestation')
  $controls = $lifecycle + @(
    'Restricted Content Discovery', 'Restricted SharePoint Search', 'Restricted Access Control',
    'Data access governance reports', 'Site access review', 'Block download', 'Content management assessment',
    'SharePoint agent insights', 'Authentication context', 'DSPM oversharing assessment'
  )
  $defaults = @('Default link type', 'Default link permission', 'SharePoint external sharing',
                'OneDrive external sharing', 'Anyone link expiration', 'Guest expiration')
  $settings = $controls + $defaults
  $requiredKeys = @{
    'Control register' = $controls
    'Tenant sharing defaults' = $defaults
    'Lifecycle policy plan' = $lifecycle
    'Rationale and deviations' = $settings + 'RCD delegation'
  }
  $columns = [ordered]@{
    'Control register' = @('Control', 'Wave step', 'Path', 'PowerShell', 'North Star use', 'Removal', 'License', 'Status', 'Sources')
    'Tenant sharing defaults' = @('Setting', 'Path', 'PowerShell', 'Microsoft default', 'North Star value', 'Site override', 'Sources')
    'Lifecycle policy plan' = @('Control', 'Foundation', 'Controlled pilot', 'Production', 'Scale', 'Threshold', 'Active action', 'Simulation reviewers')
    'Rationale and deviations' = @('Setting', 'Why', 'Trade-off', 'Deviate when', 'Approver')
    'Branch controls' = @('ID', 'Control or command', 'Runbook step')
  }
  foreach ($heading in $columns.Keys) {
    $table = Get-SectionTable $oversharing $heading
    if ($heading -eq 'Branch controls') { $branches = $table }
    $want = $columns[$heading]
    if (-not $table -or ($table.Header -join '|') -cne ($want -join '|')) {
      Fail "SharePoint O1: '$heading' requires columns '$($want -join ' | ')'"
      continue
    }
    if ($requiredKeys.ContainsKey($heading)) {
      $rule = if ($heading -eq 'Rationale and deviations') { 'O2' } else { 'O1' }
      Test-OversharingKeySet "SharePoint $rule $heading" $requiredKeys[$heading] @($table.Rows | ForEach-Object { $_[0] })
    }
    foreach ($row in $table.Rows) {
      $key = $row[0]
      if ($row.Count -ne $want.Count) {
        Fail "SharePoint O1: '$heading' row '$key' has $($row.Count) cells; expected $($want.Count)"
        continue
      }
      for ($i = 0; $i -lt $want.Count; $i++) {
        if (-not $row[$i]) { Fail "SharePoint O1: '$heading' row '$key' has an empty '$($want[$i])' cell" }
      }
      if ($heading -eq 'Lifecycle policy plan') {
        for ($i = 1; $i -le 4; $i++) {
          $mode = if ($i -le 2) { 'Simulat(e|ion)' } else { 'Active' }
          if ($row[$i] -notmatch "^$mode\b") { Fail "SharePoint O2: '$key' has an invalid mode at $($want[$i]): '$($row[$i])'" }
        }
      }
      if ($heading -eq 'Control register') {
        $verified = [datetime]::MinValue
        if ($row[$want.IndexOf('Status')] -notmatch '\S\s+(\d{4}-\d{2}-\d{2})$' -or
            -not [datetime]::TryParseExact($Matches[1], 'yyyy-MM-dd', [cultureinfo]::InvariantCulture, 'None', [ref]$verified)) {
          Fail "SharePoint O2: '$key' requires a status and YYYY-MM-DD verification date"
        }
      }
      if ($want[-1] -eq 'Sources') {
        foreach ($citation in ($row[-1] -split ',\s*')) {
          if ($citation -cnotmatch '^\[(S-\d{3,})\]$' -or -not $sourceIds.ContainsKey($Matches[1])) {
            Fail "SharePoint O2: '$key' requires a registered [S-nnn] source, got '$citation'"
          }
        }
      }
    }
  }
  # Delegation is revalidated with RCD, not a separate register row.
  $checklist = Read-Text (Join-Path $appendix 'revalidation-checklist.md')
  $section = [regex]::Match([string]$checklist, '(?ms)^## SharePoint oversharing controls[ \t]*\r?\n(.*?)(?=^#{1,2} |\z)')
  if (-not $section.Success) { Fail "SharePoint O2: missing '## SharePoint oversharing controls' in revalidation-checklist.md" }
  else {
    $names = @([regex]::Matches($section.Groups[1].Value, '(?m)^- \[[ xX]\] ([^:\r\n]+):') | ForEach-Object { $_.Groups[1].Value })
    Test-OversharingKeySet 'SharePoint O2 revalidation' $settings $names
  }

  # O3: compare only the decision tree immediately preceding the branch table.
  $tree = [regex]::Match($oversharing, '(?m)^```mermaid\s+flowchart TD\b([^`]*)^```\s+^### Branch controls\s*$')
  $edges = @{}
  $mappings = @{}
  # Match complete statements so alternate, chained or grouped edges cannot go uncounted.
  $node = '[A-Za-z][A-Za-z0-9_]*(?:\["[^"]*"\]|\{"[^"]*"\})?'
  $branchPattern = '^' + $node + '\s*-->\s*(?:\|([^|]*)\|\s*)?' + $node + '$'
  foreach ($line in ($tree.Groups[1].Value -split '\r?\n')) {
    $statement = $line.Trim()
    if (-not $statement -or $statement -cmatch '^acc(?:Title|Descr):[^;]*$') { continue }
    if ($statement -cnotmatch $branchPattern) {
      Fail "SharePoint O3: unsupported decision tree statement '$statement'; use one --> branch per line"
      continue
    }
    $label = if ($Matches.ContainsKey(1)) { $Matches[1].Trim() } else { '' }
    if ($label -cnotmatch '^(B[0-9]{2,})\s+\S') {
      Fail "SharePoint O3: missing branch ID or action on '$label'"
      continue
    }
    $key = $Matches[1]
    if ($edges.ContainsKey($key)) { Fail "SharePoint O3: duplicate tree branch '$key'" }
    $edges[$key] = $true
  }
  if (-not $edges.Count) { Fail 'SharePoint O3: expected a decision tree with branch IDs immediately before Branch controls' }
  if (-not $branches -or -not $branches.Rows.Count) { Fail 'SharePoint O3: missing Branch controls table or mappings' }
  else {
    foreach ($row in $branches.Rows) {
      $key = $row[0]
      if ($key -cnotmatch '^B[0-9]{2,}$') { Fail "SharePoint O3: invalid branch ID '$key'"; continue }
      if ($mappings.ContainsKey($key)) { Fail "SharePoint O3: duplicate mapping for '$key'" }
      if (-not $edges.ContainsKey($key)) { Fail "SharePoint O3: no tree branch for '$key'" }
      $mappings[$key] = $true
    }
  }
  foreach ($key in $edges.Keys) {
    if (-not $mappings.ContainsKey($key)) { Fail "SharePoint O3: no control mapping for '$key'" }
  }
}

# ---------- Connector configuration guide (specs/026-connector-configuration-guide) ----------
$guidePath = '06-extensibility/connector-configuration-guide.md'
$guide = Read-Text (Join-Path $docs $guidePath)
if (-not $guide) { Fail 'Connector configuration: docs/06-extensibility/connector-configuration-guide.md is missing or empty' }
else {
  $sharedSetup = (Get-SectionBody $guide 'Recommendations' '##') -replace '(?s)```.*?```|<!--.*?-->', ''
  Assert-IdentityLink $sharedSetup 'Connector guide before synced or live setup' $consentLink
  $stageCriteria = '10-roadmap-maturity/stage-criteria.md'
  $inboundPages = @(
    '05-security-compliance-responsible-ai/oversharing-remediation.md'
    '06-extensibility/index.md'
    '06-extensibility/connectors-and-actions.md'
    '08-integration-workflows/reference-designs.md'
    $stageCriteria
  )
  foreach ($path in $inboundPages) {
    $content = [string](Read-Text (Join-Path $docs $path)) -replace '(?s)```.*?```|<!--.*?-->', ''
    $location = ''
    if ($path -ceq $stageCriteria) {
      $location = ' in the Controlled pilot Governance row'
      $pilot = Get-SectionTable $content 'Stage criteria: Controlled pilot'
      $content = if ($pilot) {
        ($pilot.Rows | Where-Object { $_[0] -ceq 'Governance' } | ForEach-Object { $_ -join '|' }) -join "`n"
      }
    }
    $target = if ($path.StartsWith('06-extensibility/', [System.StringComparison]::Ordinal)) {
      './connector-configuration-guide.md'
    } else { "../$guidePath" }
    if ($content -cnotmatch ('(?<!!)\[[^\]\r\n]+\]\(' + [regex]::Escape($target) + '(#[^)\s]+)?\)')) {
      Fail "Connector configuration: docs/$path is missing the guide link$location"
    }
  }
  $steps = 'Prerequisites', 'Selection', 'Create', 'Access', 'Identity mapping', 'Content and aliases',
           'Semantic labels', 'Schema attributes', 'Full crawl', 'Incremental crawl', 'Discovery'
  $checks = 'Identity mapping', 'Query', 'Semantic labels', 'Crawl', 'Access', 'Oversharing'
  $tables = [ordered]@{
    'Connector settings' = 'Step', 'Applies to', 'Path', 'Role', 'Microsoft default', 'North Star value', 'Status', 'Sources'
    'Setting rationale'  = 'Step', 'Why', 'Trade-off', 'Deviate when', 'Approver'
    'Pre-rollout checks' = 'Check', 'Owner', 'Method', 'Pass condition', 'Evidence'
  }
  foreach ($heading in $tables.Keys) {
    $table = Get-SectionTable $guide $heading
    $columns = $tables[$heading]
    if (-not $table -or ($table.Header -join '|') -cne ($columns -join '|')) {
      Fail "Connector configuration: '### $heading' needs a table with columns '$($columns -join ' | ')'"
      continue
    }
    $kind = $columns[0].ToLowerInvariant()
    $expected = if ($kind -eq 'check') { $checks } else { $steps }
    $seen = @{}
    foreach ($row in $table.Rows) {
      $key = $row[0]
      if ($key -cnotin $expected) { Fail "${heading}: unknown $kind '$key'"; continue }
      if ($seen.ContainsKey($key)) { Fail "${heading}: duplicate $kind '$key'" }
      $seen[$key] = $true
      if ($row.Count -ne $columns.Count) { Fail "${heading}: '$key' needs $($columns.Count) cells"; continue }
      for ($i = 1; $i -lt $columns.Count; $i++) {
        if (-not $row[$i]) { Fail "${heading}: '$key' has an empty '$($columns[$i])' cell" }
      }
      if ($heading -eq 'Connector settings') {
        $date = [datetime]::MinValue
        if ($row[6] -notmatch '[A-Za-z].*?\b(\d{4}-\d{2}-\d{2})\b' -or
            -not [datetime]::TryParseExact($Matches[1], 'yyyy-MM-dd', [cultureinfo]::InvariantCulture, 'None', [ref]$date)) {
          Fail "Connector settings: '$key' needs a status and valid YYYY-MM-DD verification date"
        }
        $ids = [regex]::Matches($row[7], '\[(S-\d{3,})\]')
        if (-not $ids.Count) { Fail "Connector settings: '$key' cites no [S-nnn] source" }
        foreach ($id in $ids) {
          if (-not $sourceIds.ContainsKey($id.Groups[1].Value)) { Fail "Connector settings: '$key' cites unknown source $($id.Value)" }
        }
      }
    }
    foreach ($key in $expected) {
      if (-not $seen.ContainsKey($key)) { Fail "${heading}: missing $kind '$key'" }
    }
  }
  $checklist = Read-Text (Join-Path $appendix 'revalidation-checklist.md')
  $section = Get-Block ($checklist -split "`r?`n") 'Connector configuration items'
  foreach ($step in $steps) {
    $count = [regex]::Matches($section, "(?m)^- \[[ xX]\] $([regex]::Escape($step)):[ \t]+\S").Count
    if ($count -ne 1) { Fail "Connector configuration items: '$step' has $count revalidation checkboxes (expected one)" }
  }
}

# ---------- Links, source ids, content safety (all pages) ----------
$guid = '\b[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}\b'
$secret = '(?i)(password|passwd|secret|api[_-]?key|token)\s*[:=]\s*["'']?[A-Za-z0-9/+_\-]{12,}|-----BEGIN [A-Z ]*PRIVATE KEY|AKIA[0-9A-Z]{16}|eyJ[A-Za-z0-9_\-]{20,}\.'
$studio = [System.Collections.Generic.List[string]]::new()
foreach ($f in $mdFiles) {
  $rel = Rel $f.FullName
  $t = Get-Content -Raw -LiteralPath $f.FullName
  $inFence = $false
  $ln = 0
  foreach ($line in ($t -split "`r?`n")) {
    $ln++
    if ($line -match '^```') { $inFence = -not $inFence; continue }
    if ($inFence) { continue }
    foreach ($m in [regex]::Matches($line, '\]\(([^)\s]+)\)')) {
      $target = $m.Groups[1].Value
      if ($target -match '^(https?:|mailto:|#)') { continue }
      $path = ($target -split '#')[0]
      if ($path -match '(^|/)identity-baseline\.md$' -and $target.Contains('#') -and ($target -split '#', 2)[1] -cnotin $identityAnchors) {
        Fail "Identity I4: ${rel}:$ln unknown baseline anchor '$target'"
      }
      if (-not $path) { continue }
      $resolved = Join-Path (Split-Path $f.FullName) $path
      if (-not (Test-Path -LiteralPath $resolved)) { Fail "${rel}:$ln broken link '$target'" }
    }
    if ($line -match 'Copilot Studio') { $studio.Add("${rel}:$ln") }
  }
  foreach ($m in [regex]::Matches($t, '\[(S-\d{3,})\]')) {
    if (-not $sourceIds.ContainsKey($m.Groups[1].Value)) { Fail "$rel cites unknown source $($m.Groups[1].Value)" }
  }
  if ($t -match $guid) { Fail "$rel contains a GUID-like identifier (possible tenant or object id)" }
  if ($t -match $secret) { Fail "$rel contains a possible secret" }
}
foreach ($svg in (Get-ChildItem $docs -Recurse -Filter *.drawio.svg -File | Where-Object { $_.FullName -notmatch '[\\/]assets[\\/]' })) {
  $t = Get-Content -Raw -LiteralPath $svg.FullName
  $stripped = $t -replace 'base64,[A-Za-z0-9+/=]+', 'base64,'
  $stripped = $stripped -replace 'image=data:image/svg\+xml,[A-Za-z0-9+/=]+', 'image=data:'
  if ($stripped -match $guid) { Fail "$(Rel $svg.FullName) contains a GUID-like identifier" }
}

# ---------- Root README (landing page; specs/013-main-readme) ----------
$rootReadme = Read-Text (Join-Path $Root 'README.md')
if (-not $rootReadme) { Fail 'README.md is missing at the repository root' }
else {
  # R-LINK: relative links and images resolve from the repository root
  $inFence = $false
  $ln = 0
  foreach ($line in ($rootReadme -split "`r?`n")) {
    $ln++
    if ($line -match '^```') { $inFence = -not $inFence; continue }
    if ($inFence) { continue }
    foreach ($m in [regex]::Matches($line, '\]\(([^)\s]+)(?:\s+"[^"]*")?\)')) {
      $target = $m.Groups[1].Value
      if ($target -match '^(https?:|mailto:|#)') { continue }
      $path = ($target -split '#')[0]
      if (-not $path) { continue }
      if (-not (Test-Path -LiteralPath (Join-Path $Root $path))) { Fail "README.md:$ln broken link '$target'" }
    }
  }

  # R-SAFE
  if ($rootReadme -match $guid) { Fail 'README.md contains a GUID-like identifier (possible tenant or object id)' }
  if ($rootReadme -match $secret) { Fail 'README.md contains a possible secret' }

  # Sentences of the section 01 Summary, with links replaced by their text and whitespace collapsed
  $s01 = Read-Text (Join-Path $docs '01-vision-and-scope/index.md')
  $summary = ''
  if ($s01) { $summary = [regex]::Match($s01, '(?ms)^## Summary\s*$(.*?)(?=^## )').Groups[1].Value }
  $summary = (($summary -replace '\[([^\]]*)\]\([^)]*\)', '$1') -replace '\s+', ' ').Trim()
  $sentences = @(if ($summary) { [regex]::Split($summary, '(?<=[.!?])\s+') | Where-Object { $_ } })
  $vision = if ($sentences.Count -gt 0) { $sentences[0] } else { $null }
  $objectives = $sentences | Where-Object { $_ -match 'define success:' } | Select-Object -First 1
  $scope = if ($sentences.Count -gt 1) { $sentences[-1] } else { $null }
  $flat = $rootReadme -replace '\s+', ' '

  # R-VISION, R-SCOPE
  if (-not $vision) { Fail 'README check: cannot read the vision sentence from the section 01 Summary' }
  elseif (-not $flat.Contains($vision)) { Fail 'README.md vision sentence differs from the section 01 Summary' }
  if (-not $scope) { Fail 'README check: cannot read the scope sentence from the section 01 Summary' }
  elseif (-not $flat.Contains($scope)) { Fail 'README.md scope sentence differs from the section 01 Summary' }

  # R-OBJ: five link titles carry the objective names of the section 01 Summary, in order
  if (-not $objectives) { Fail 'README check: cannot read the objectives sentence from the section 01 Summary' }
  else {
    $titles = @([regex]::Matches($rootReadme, '\]\([^)\s]+\s+"([^"]+)"\)') | ForEach-Object { $_.Groups[1].Value })
    if ($titles.Count -ne 5) { Fail "README.md has $($titles.Count) objective link titles; expected 5" }
    $last = -1
    foreach ($title in $titles) {
      $name = $title.Substring(0, 1).ToLowerInvariant() + $title.Substring(1)
      $pos = $objectives.IndexOf($name, [System.StringComparison]::Ordinal)
      if ($pos -lt 0) { Fail "README.md objective '$title' doesn't match the section 01 Summary" }
      elseif ($pos -lt $last) { Fail 'README.md objectives are out of order' }
      else { $last = $pos }
    }
  }

  # R-COMP: every glossary component is named
  foreach ($c in $components) {
    if (-not $flat.Contains($c)) { Fail "README.md doesn't name the component '$c'" }
  }

  # R-WORDS: rendered text only (no alt text, trademark line, link targets or titles, separators)
  $w = $rootReadme -replace '(?s)```.*?```', '' -replace '(?s)<!--.*?-->', ''
  $w = $w -replace '!\[[^\]]*\]\([^)]*\)', '' -replace '\[([^\]]*)\]\([^)]*\)', '$1'
  $w = (($w -split "`r?`n") | Where-Object { $_ -notmatch 'are trademarks of the Microsoft group of companies' }) -join "`n"
  $w = $w -replace '<[^>]+>', ''
  # The process section (how changes are made, contributing, security) isn't landing content:
  # it's excluded from the 200-word count and capped on its own.
  $process = [regex]::Match($w, '(?ms)^## How this repository is built[ \t]*\r?\n.*?(?=^## |\z)')
  if ($process.Success) {
    $w = $w.Remove($process.Index, $process.Length)
    $processWords = @($process.Value -split '\s+' | Where-Object { $_ -match '[\p{L}\p{N}]' }).Count
    if ($processWords -gt 100) { Fail "README.md section 'How this repository is built' has $processWords words (limit 100)" }
  }
  $words = @($w -split '\s+' | Where-Object { $_ -match '[\p{L}\p{N}]' }).Count
  if ($words -gt 200) { Fail "README.md has $words words (limit 200)" }
}

# ---------- Git hygiene ----------
try {
  Push-Location $Root
  foreach ($p in 'docs/assets', 'docs/reference') {
    $tracked = @(git ls-files $p 2>$null)
    if ($tracked.Count -gt 0) { Fail "Files under $p are tracked by Git (icon sets and reference input must never be committed): $($tracked[0])" }
  }
}
catch { Warn 'Could not run git to check tracked files' }
finally { Pop-Location }

if ($studio.Count -gt 0) { $notes.Add("Copilot Studio mentions to review manually (scope statements and reference notes only): $($studio.Count)`n  " + (($studio | Select-Object -First 40) -join "`n  ")) }

# ---------- Report ----------
Write-Host ''
Write-Host "North Star documentation validation: $($mdFiles.Count) pages, $($diagramDefs.Count) diagrams, $($sourceIds.Count) sources"
foreach ($n in $notes) { Write-Host "NOTE: $n" -ForegroundColor Cyan }
foreach ($w in $warnings) { Write-Host "WARN: $w" -ForegroundColor Yellow }
foreach ($f in $failures) { Write-Host "FAIL: $f" -ForegroundColor Red }
Write-Host ''
$code = 0
if ($failures.Count -gt 0) {
  Write-Host "FAILED: $($failures.Count) failure(s), $($warnings.Count) warning(s)" -ForegroundColor Red
  $code = 1
}
else {
  Write-Host "PASSED: 0 failures, $($warnings.Count) warning(s)" -ForegroundColor Green
}
if ($null -ne $CompletionCode) { $CompletionCode.Value = $code }
exit $code
