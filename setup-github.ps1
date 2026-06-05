# Create GitHub repo and push
# Usage: .\setup-github.ps1

Set-Location $PSScriptRoot

function Get-GhPath {
    if (Get-Command gh -ErrorAction SilentlyContinue) {
        return "gh"
    }

    $portable = Join-Path $env:TEMP "gh-cli\bin\gh.exe"
    if (Test-Path $portable) {
        return $portable
    }

    Write-Host "Downloading GitHub CLI..." -ForegroundColor Cyan
    $zip = Join-Path $env:TEMP "gh.zip"
    $dir = Join-Path $env:TEMP "gh-cli"
    Invoke-WebRequest -Uri "https://github.com/cli/cli/releases/download/v2.69.0/gh_2.69.0_windows_amd64.zip" -OutFile $zip
    if (Test-Path $dir) { Remove-Item $dir -Recurse -Force }
    Expand-Archive -Path $zip -DestinationPath $dir -Force
    return (Join-Path $dir "bin\gh.exe")
}

function Test-GhLoggedIn {
    param([string]$Gh)
    & $Gh auth status 1>$null 2>$null
    return $LASTEXITCODE -eq 0
}

$gh = Get-GhPath

if (-not (Test-GhLoggedIn -Gh $gh)) {
    Write-Host ""
    Write-Host "Log in to GitHub (browser will open):" -ForegroundColor Cyan
    & $gh auth login --hostname github.com --git-protocol https --web
    if ($LASTEXITCODE -ne 0) {
        Write-Host "GitHub login failed. Run again after authorizing in the browser." -ForegroundColor Red
        exit 1
    }
}

$repoName = "gulab-and-co"
$desc = "Gulab and Co Buyers Agents - luxury editorial website"

Write-Host ""
Write-Host "Creating public repo: $repoName" -ForegroundColor Cyan
& $gh repo create $repoName --public --source=. --remote=origin --push --description $desc

if ($LASTEXITCODE -eq 0) {
    $url = & $gh repo view --json url -q .url
    Write-Host ""
    Write-Host "Repo live: $url" -ForegroundColor Green
    Write-Host "Others can clone with:" -ForegroundColor White
    Write-Host ('  git clone ' + $url) -ForegroundColor Gray
} else {
    Write-Host "Repo create failed. If the repo already exists, run: git push -u origin main" -ForegroundColor Yellow
    exit 1
}
