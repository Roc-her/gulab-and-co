# Gulab & Co — Deploy Script
# Run from PowerShell: .\deploy.ps1

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

Write-Host "`n=== Gulab & Co Deploy ===" -ForegroundColor Cyan
Write-Host "Choose deployment method:`n"
Write-Host "  1. Netlify (recommended — forms + custom domain)"
Write-Host "  2. Preview locally`n"

$choice = Read-Host "Enter 1 or 2"

if ($choice -eq "1") {
    Write-Host "`nLogging in to Netlify (browser will open)..." -ForegroundColor Yellow
    npx netlify-cli login
    Write-Host "`nDeploying to production..." -ForegroundColor Yellow
    npx netlify-cli deploy --prod --dir=.
    Write-Host "`nDone! Connect gulabandco.com.au in Netlify → Domain management" -ForegroundColor Green
}
elseif ($choice -eq "2") {
    Write-Host "`nStarting local server at http://localhost:3000" -ForegroundColor Green
    npx serve .
}
else {
    Write-Host "Invalid choice." -ForegroundColor Red
}
