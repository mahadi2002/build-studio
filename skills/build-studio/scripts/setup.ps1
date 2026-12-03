# build-studio first-run setup (PowerShell). Same behavior and marker as setup.sh.
#   setup.ps1            print what would be installed (nothing changes)
#   setup.ps1 -Status    print "needed" or "done"
#   setup.ps1 -Yes       install, then record the answer
#   setup.ps1 -Decline   record "declined" for this list, install nothing
param([switch]$Status, [switch]$Yes, [switch]$Decline)
$ErrorActionPreference = 'Stop'

$Root = Split-Path -Parent $PSScriptRoot
$SetupFile = Join-Path $Root 'references/setup.md'
$MarkerDir = Join-Path $HOME '.claude/build-studio'
$Marker = Join-Path $MarkerDir 'setup.json'
$SkillsCli = 'skills@1.10.0'
$env:DISABLE_TELEMETRY = '1'
$Lines = (Get-Content -Raw -Encoding UTF8 $SetupFile) -replace "`r", '' -split "`n"

function Get-Rows([string]$Heading) {
  $in = $false; $rows = @()
  foreach ($l in $Lines) {
    if ($l -eq "## $Heading") { $in = $true; continue }
    if ($l -like '## *') { $in = $false }
    if ($in -and $l.StartsWith('|')) { $rows += $l }
  }
  $rows | Select-Object -Skip 2 | ForEach-Object {
    , (($_.Trim().Trim('|') -split '\|') | ForEach-Object { $_.Trim().Replace('`', '') })
  }
}

function Get-ListHash {
  $in = $false; $sb = New-Object System.Text.StringBuilder
  foreach ($l in $Lines) {
    if ($l -match '^## (Install|Plugins)$') { $in = $true }
    if ($l -match '^## (Built in|Bundled|Frozen|Never)') { $in = $false }
    if ($in) { [void]$sb.Append($l + "`n") }
  }
  $bytes = [System.Text.Encoding]::UTF8.GetBytes($sb.ToString())
  $h = [System.Security.Cryptography.SHA256]::Create().ComputeHash($bytes)
  (($h | ForEach-Object { $_.ToString('x2') }) -join '').Substring(0, 16)
}
$Hash = Get-ListHash

function Save-Answer([string]$Answer) {
  New-Item -ItemType Directory -Force $MarkerDir | Out-Null
  $json = '{"list":"' + $Hash + '","answer":"' + $Answer + '","date":"' + (Get-Date).ToUniversalTime().ToString('yyyy-MM-dd') + '"}'
  [System.IO.File]::WriteAllText($Marker, $json + "`n")
}

if ($Status) {
  if ((Test-Path $Marker) -and ((Get-Content -Raw $Marker) -match [regex]::Escape("`"list`":`"$Hash`""))) { 'done' } else { 'needed' }
  exit 0
}
if ($Decline) { Save-Answer 'declined'; 'recorded: declined (asks again when the list changes)'; exit 0 }

$script:Fails = 0
function Invoke-Step([string[]]$Cmd) {
  '+ ' + ($Cmd -join ' ')
  if (-not $Yes) { return }
  & $Cmd[0] $Cmd[1..($Cmd.Length - 1)]
  if ($LASTEXITCODE -ne 0) { "FAILED: $($Cmd -join ' ')"; $script:Fails++ }
}

if (-not (Get-Command npx -ErrorAction SilentlyContinue)) { 'npx not found: install Node.js LTS first'; exit 1 }
'## Skills (Claude Code and Codex)'
foreach ($r in Get-Rows 'Install') {
  $skills = $r[0] -split ',\s*'
  $agents = if ($r[4] -eq 'codex') { @('codex') } else { @('claude-code', 'codex') }
  Invoke-Step (@('npx', '-y', $SkillsCli, 'add', "$($r[1])@$($r[2])", '-s') + $skills + @('-a') + $agents + @('-g', '-y'))
}

'## Plugins (Claude Code)'
$seen = @{}
# The claude CLI: on PATH, or the copy the Claude desktop app bundles.
$ClaudeBin = (Get-Command claude -ErrorAction SilentlyContinue).Source
if (-not $ClaudeBin) {
  $ClaudeBin = Get-ChildItem (Join-Path $env:APPDATA 'Claude/claude-code/*/*/claude.exe') -ErrorAction SilentlyContinue |
    Sort-Object { [version]($_.Directory.Parent.Name) } | Select-Object -Last 1 -ExpandProperty FullName
}
if ($ClaudeBin) {
  # Skip plugins already installed from any marketplace, including ones synced from claude.ai.
  # List lines start with a marker symbol (">" or a Unicode arrow) before the name.
  [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
  $have = @(& $ClaudeBin plugin list 2>$null | ForEach-Object { if ($_ -match '^\s*\S+\s+([^@\s]+)@\S+\s*$') { $Matches[1] } })
  $have += @(Get-ChildItem (Join-Path $env:APPDATA 'Claude/rpm') -Recurse -Filter plugin.json -ErrorAction SilentlyContinue |
    Where-Object { $_.Directory.Name -eq '.claude-plugin' } | ForEach-Object { (Get-Content -Raw $_.FullName | ConvertFrom-Json).name })
  $mkts = @(& $ClaudeBin plugin marketplace list 2>$null | ForEach-Object { if ($_ -match '^\s*\S+\s+(\S+)\s*$') { $Matches[1] } })
  foreach ($r in Get-Rows 'Plugins') {
    if ($have -contains $r[0]) { "= $($r[0]) already installed"; continue }
    if (($mkts -notcontains $r[1]) -and -not $seen[$r[1]]) { Invoke-Step @($ClaudeBin, 'plugin', 'marketplace', 'add', $r[2]); $seen[$r[1]] = $true }
    Invoke-Step @($ClaudeBin, 'plugin', 'install', "$($r[0])@$($r[1])", '--scope', 'user')
  }
} else {
  'No claude CLI found. In Claude Code''s message box (not a terminal), type:'
  foreach ($r in Get-Rows 'Plugins') {
    if (-not $seen[$r[1]]) { "  /plugin marketplace add $($r[2])"; $seen[$r[1]] = $true }
    "  /plugin install $($r[0])@$($r[1])"
  }
}

if ($Yes) {
  if ($script:Fails -eq 0) { Save-Answer 'yes'; 'setup done' }
  else { "$($script:Fails) step(s) failed; marker not written, so setup is offered again"; exit 1 }
} else { '(dry run: nothing installed; run with -Yes to install)' }
