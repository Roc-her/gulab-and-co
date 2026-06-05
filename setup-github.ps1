# Create GitHub repo and push — run after: gh auth login
# Usage: .\setup-github.ps1

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$gh = if (Get-Command gh -ErrorAction SilentlyContinue) { "gh" } else { "$env:TEMP\gh-cli\bin\gh.exe" }

if (-not (Test-Path $gh) -and $gh -ne "gh") {
  Write-Host "GitHub CLI not found. Install from https://cli.github.com or run:" -ForegroundColor Yellow
  Write-Host "  winget install GitHub.cli" -ForegroundColor White
  exit 1
}

& $gh auth status 2>$null
if ($LASTEXITCODE -ne 0) {
  Write-Host "Log in to GitHub first:" -ForegroundColor Cyan
  & $gh auth login --hostname github.com --git-protocol https --web
}

$repoName = "gulab-and-co"
Write-Host "`nCreating public repo: $repoName" -ForegroundColor Cyan
& $gh repo create $repoName --public --source=. --remote=origin --push --description "Gulab and Co Buyers Agents — luxury editorial website (Gold Coast and Australia wide)"

if ($LASTEXITCODE -eq 0) {
  $url = & $gh repo view --json url -q .url
  Write-Host "`nRepo live: $url" -ForegroundColor Green
  Write-Host "Others can clone with:" -ForegroundColor White
  Write-Host "  git clone $url" -ForegroundColor Gray
}
