param(
    [Parameter(Mandatory = $true)]
    [string]$Project,

    [Parameter(Mandatory = $false)]
    [string]$RepoPath = "",

    [Parameter(Mandatory = $true)]
    [string]$Goal,

    [Parameter(Mandatory = $true)]
    [string]$Completed,

    [Parameter(Mandatory = $true)]
    [string]$NextStep,

    [Parameter(Mandatory = $false)]
    [string]$RecommendedModel = "Gemini 4 Hydrogen (Medium)",

    [Parameter(Mandatory = $false)]
    [string]$Notes = "Preserve existing project architecture, conventions, and passing tests."
)

$ErrorActionPreference = "Stop"

$handoffDir = Join-Path $HOME ".gemini\config\handoffs"
if (-not (Test-Path $handoffDir)) {
    New-Item -ItemType Directory -Path $handoffDir -Force | Out-Null
}

$slug = ($Project.ToLower() -replace "[^a-z0-9\-]+", "-").Trim("-")
$handoffFile = Join-Path $handoffDir "$slug.md"
$timestamp = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")

$branch = "-"
$lastCommit = "-"
$dirtySummary = "None"

if ($RepoPath -and (Test-Path $RepoPath)) {
    $b = (git -C $RepoPath rev-parse --abbrev-ref HEAD 2>$null)
    if ($b) { $branch = $b }

    $lc = (git -C $RepoPath log -1 --pretty=format:"%h %s (%cr)" 2>$null)
    if ($lc) { $lastCommit = $lc }

    $statusLines = @(git -C $RepoPath status --short 2>$null)
    if ($statusLines.Count -gt 0) {
        $preview = ($statusLines | Select-Object -First 15) -join "`n"
        if ($statusLines.Count -gt 15) {
            $preview += "`n... (+$($statusLines.Count - 15) more files)"
        }
        $dirtySummary = $preview
    }
}

$bt = [char]96
$fence = "$bt$bt$bt"

$content = @"
# Fresh-Chat Handoff Snapshot: $Project
- **Updated:** $timestamp
- **Workspace Path:** ${bt}$RepoPath${bt}
- **Git Branch:** ${bt}$branch${bt}
- **Last Commit:** ${bt}$lastCommit${bt}
- **Recommended Model for Next Chat:** ${bt}$RecommendedModel${bt}

## 1. Core Goal & Active Constraints
$Goal

- **Constraints:** $Notes

## 2. Completed in Previous Chat
$Completed

## 3. Exact Next Step (Start Here Immediately)
$NextStep

## 4. Working Tree Snapshot (${bt}git status --short${bt})
${fence}text
$dirtySummary
${fence}
"@

Set-Content -Path $handoffFile -Value $content -Encoding UTF8
Write-Host "Handoff saved to: $handoffFile" -ForegroundColor Green
