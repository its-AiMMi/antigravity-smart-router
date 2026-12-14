param(
    [Parameter(Mandatory = $false)]
    [string]$RepoPath = ""
)

$ErrorActionPreference = "SilentlyContinue"

function Get-RepoPulse {
    param(
        [string]$ProjectName,
        [string]$Path
    )

    if (-not $Path -or -not (Test-Path $Path)) {
        return [PSCustomObject]@{
            Project          = $ProjectName
            Path             = $Path
            Exists           = $false
            Branch           = "-"
            DirtyFiles       = 0
            HighRiskTouched  = $false
            LastCommit       = "-"
            HasStatusDoc     = $false
            SuggestedBaseline = "Gemini 4 Hydrogen (Medium)"
            Reason           = "Workspace path not currently on disk"
        }
    }

    $branch = (git -C $Path rev-parse --abbrev-ref HEAD 2>$null)
    if (-not $branch) { $branch = "non-git" }

    $statusLines = @(git -C $Path status --porcelain 2>$null)
    $dirtyCount = $statusLines.Count

    $highRiskPattern = "migration|schema|prisma|drizzle|supabase|auth|security|rls|middleware|fly\.toml|dockerfile"
    $highRisk = $false
    foreach ($line in $statusLines) {
        if ($line -match $highRiskPattern) {
            $highRisk = $true
            break
        }
    }

    $lastCommit = (git -C $Path log -1 --pretty=format:"%h %s (%cr)" 2>$null)
    if (-not $lastCommit) { $lastCommit = "-" }

    $hasStatus = (Test-Path (Join-Path $Path "STATUS.md")) -or (Test-Path (Join-Path $Path "TODO.md"))

    if ($highRisk) {
        $model  = "Gemini 4 Carbon (High)"
        $reason = "High-risk files touched (DB/schema/auth/infra)"
    } elseif ($dirtyCount -ge 6) {
        $model  = "Gemini 4 Carbon (Medium)"
        $reason = "Multi-file work in progress ($dirtyCount modified files)"
    } elseif ($dirtyCount -gt 0) {
        $model  = "Gemini 4 Hydrogen (Medium)"
        $reason = "Light iterative edits ($dirtyCount modified files)"
    } else {
        $model  = "Gemini 4 Hydrogen (Medium)"
        $reason = "Clean working tree — fast daily driver until heavy architecture/debug"
    }

    return [PSCustomObject]@{
        Project           = $ProjectName
        Path              = $Path
        Exists            = $true
        Branch            = $branch
        DirtyFiles        = $dirtyCount
        HighRiskTouched   = $highRisk
        LastCommit        = $lastCommit
        HasStatusDoc      = $hasStatus
        SuggestedBaseline = $model
        Reason            = $reason
    }
}

$results = @()

if ($RepoPath) {
    $name = Split-Path -Leaf $RepoPath
    $results += Get-RepoPulse -ProjectName $name -Path $RepoPath
} else {
    $projectsDir = Join-Path $HOME ".gemini\config\projects"
    if (Test-Path $projectsDir) {
        $files = Get-ChildItem -Path $projectsDir -Filter "*.json"
        foreach ($f in $files) {
            $json = Get-Content $f.FullName -Raw | ConvertFrom-Json
            if ($json.name -eq "swarm/swarm_board") { continue }

            $uris = @()
            if ($json.projectResources -and $json.projectResources.resources) {
                foreach ($r in $json.projectResources.resources) {
                    if ($r.gitFolder -and $r.gitFolder.folderUri) {
                        $uris += $r.gitFolder.folderUri
                    } elseif ($r.folder -and $r.folder.folderUri) {
                        $uris += $r.folder.folderUri
                    } elseif ($r.folderUri) {
                        $uris += $r.folderUri
                    }
                }
            }

            if ($uris.Count -eq 0) {
                $results += [PSCustomObject]@{
                    Project           = $json.name
                    Path              = "(No linked folder)"
                    Exists            = $false
                    Branch            = "-"
                    DirtyFiles        = 0
                    HighRiskTouched   = $false
                    LastCommit        = "-"
                    HasStatusDoc      = $false
                    SuggestedBaseline = "Gemini 4 Hydrogen (Medium)"
                    Reason            = "Default fast daily driver"
                }
            } else {
                foreach ($u in $uris) {
                    $decoded = [System.Uri]::UnescapeDataString(($u -replace "^file:///", ""))
                    $decoded = $decoded -replace "/", "\"
                    $results += Get-RepoPulse -ProjectName $json.name -Path $decoded
                }
            }
        }
    }
}

$results | ConvertTo-Json -Depth 4
