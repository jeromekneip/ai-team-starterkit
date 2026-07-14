# Optional hygiene check. Read-only; exit 0 clean, exit 1 with findings.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$findings = [System.Collections.Generic.List[string]]::new()

# 1. Root allowlist
$allow = @('CLAUDE.md','AGENTS.md','CHANGELOG.md','README.md','LICENSE','.gitignore','.git',
           '.claude','.codex','policies','knowledge','work','deliverables','scripts')
Get-ChildItem -LiteralPath $root -Force | Where-Object { $_.Name -notin $allow } |
  ForEach-Object { $findings.Add("unexpected item in workspace root: $($_.Name)") }

# 2. Deliverables naming
$wsPolicy = Join-Path $root 'policies\workspace.md'
$policyText = if (Test-Path -LiteralPath $wsPolicy) { Get-Content -LiteralPath $wsPolicy -Raw } else { '' }
$deliv = Join-Path $root 'deliverables'
if (Test-Path -LiteralPath $deliv) {
  Get-ChildItem -LiteralPath $deliv | Where-Object Name -ne '.gitkeep' | ForEach-Object {
    if ($_.Name -cnotmatch '^\d{4}-\d{2}-\d{2}-[a-z0-9-]+$' -and $policyText -notmatch [regex]::Escape($_.Name)) {
      $findings.Add("deliverables/$($_.Name) does not match YYYY-MM-DD-slug and is not an approved project folder")
    }
  }
}

# 3+4. Agent and skill frontmatter
Get-ChildItem -LiteralPath (Join-Path $root '.claude\agents') -Filter '*.md' -ErrorAction SilentlyContinue |
  Where-Object Name -ne '_template.md' | ForEach-Object {
    $c = Get-Content -LiteralPath $_.FullName -Raw
    foreach ($k in 'name','description','model') {
      if ($c -notmatch "(?m)^$($k):") { $findings.Add("$($_.Name) missing frontmatter key: $k") }
    }
  }
Get-ChildItem -LiteralPath (Join-Path $root '.claude\skills') -Recurse -Filter 'SKILL.md' -ErrorAction SilentlyContinue |
  ForEach-Object {
    $c = Get-Content -LiteralPath $_.FullName -Raw
    foreach ($k in 'name','description') {
      if ($c -notmatch "(?m)^$($k):") { $findings.Add("$($_.FullName) missing frontmatter key: $k") }
    }
  }

# 5. AGENTS.md freshness (mtime heuristic)
$agentsMd = Join-Path $root 'AGENTS.md'
if (Test-Path -LiteralPath $agentsMd) {
  $target = (Get-Item -LiteralPath $agentsMd).LastWriteTimeUtc
  $sources = @(Get-Item -LiteralPath (Join-Path $root 'CLAUDE.md')) +
             @(Get-ChildItem -LiteralPath (Join-Path $root '.claude\agents') -Filter '*.md')
  if (($sources | Where-Object { $_.LastWriteTimeUtc -gt $target })) {
    $findings.Add('AGENTS.md is older than its sources -- run scripts/sync-agents-md.ps1')
  }
} else { $findings.Add('AGENTS.md missing -- run scripts/sync-agents-md.ps1') }

if ($findings.Count -eq 0) { Write-Host 'OK: workspace clean.'; exit 0 }
$findings | ForEach-Object { Write-Host "FINDING: $_" }
Write-Host "$($findings.Count) finding(s)."
exit 1
