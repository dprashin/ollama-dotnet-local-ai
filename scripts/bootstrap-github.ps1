<#
.SYNOPSIS
  Idempotently creates milestones and labels for this repository using the gh CLI.
.DESCRIPTION
  Labels are read from .github/labels.yml (created or updated). Milestones M0-M5 are
  created if missing. Does NOT create issues. Use -DryRun to preview.
.EXAMPLE
  ./scripts/bootstrap-github.ps1 -DryRun
  ./scripts/bootstrap-github.ps1 -Repo dprashin/ollama-dotnet-local-ai
#>
[CmdletBinding()]
param(
    [string]$Repo = 'dprashin/ollama-dotnet-local-ai',
    [switch]$DryRun
)

$ErrorActionPreference = 'Stop'
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) { throw 'gh CLI is required.' }

$root = Split-Path -Parent $PSScriptRoot

$milestones = @(
    @{ Title = 'M0 Foundation';              Description = 'Repo governance, templates, labels, workflows, docs skeleton (0.0.0)' },
    @{ Title = 'M1 Requirements & Design';   Description = 'Requirements, architecture, threat model, ADRs, backlog' },
    @{ Title = 'M2 Walking skeleton v0.1.0'; Description = 'Docker Ollama + minimal API + chat endpoint + CI build' },
    @{ Title = 'M3 Hardening v0.2.0';        Description = 'Authn/z, rate limiting, validation, prompt safety, audit logging' },
    @{ Title = 'M4 Quality v0.3.0';          Description = 'Tests, coverage, static analysis, required CI checks' },
    @{ Title = 'M5 Docs & Release v1.0.0';   Description = 'Article-style docs and first stable release' }
)

Write-Host "== Milestones ($Repo) =="
$existing = gh api "repos/$Repo/milestones?state=all&per_page=100" --paginate | ConvertFrom-Json
foreach ($m in $milestones) {
    if ($existing | Where-Object { $_.title -eq $m.Title }) {
        Write-Host "exists   $($m.Title)"
    }
    elseif ($DryRun) {
        Write-Host "would create $($m.Title)"
    }
    else {
        gh api "repos/$Repo/milestones" -f "title=$($m.Title)" -f "description=$($m.Description)" | Out-Null
        Write-Host "created  $($m.Title)"
    }
}

Write-Host "== Labels =="
$labels = @()
$cur = $null
foreach ($line in Get-Content (Join-Path $root '.github/labels.yml')) {
    if ($line -match '^- name:\s*"(.+)"') { $cur = @{ Name = $Matches[1] }; $labels += $cur }
    elseif ($line -match '^\s+color:\s*"(.+)"') { $cur.Color = $Matches[1] }
    elseif ($line -match '^\s+description:\s*"(.*)"') { $cur.Description = $Matches[1] }
}

$existingLabels = (gh label list --repo $Repo --limit 500 --json name | ConvertFrom-Json).name
foreach ($l in $labels) {
    if ($DryRun) { Write-Host "would upsert $($l.Name)"; continue }
    if ($existingLabels -contains $l.Name) {
        gh label edit $l.Name --repo $Repo --color $l.Color --description $l.Description | Out-Null
        Write-Host "updated  $($l.Name)"
    }
    else {
        gh label create $l.Name --repo $Repo --color $l.Color --description $l.Description | Out-Null
        Write-Host "created  $($l.Name)"
    }
}
Write-Host 'Done.'
