# Deploy Gulab & Co to Vercel
# Run: .\deploy-vercel.ps1

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

Write-Host "`nDeploying to Vercel..." -ForegroundColor Cyan
npx vercel deploy --prod --yes

Write-Host "`nLive at: https://gulab-and-co.vercel.app" -ForegroundColor Green
Write-Host "Note: Contact form needs Netlify or a form service — preview links work for everything else.`n"
