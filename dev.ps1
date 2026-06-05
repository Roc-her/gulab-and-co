# Local preview — opens the site in your browser
Set-Location $PSScriptRoot
$url = "http://localhost:3000/"
Write-Host ""
Write-Host "  Gulab & Co local preview" -ForegroundColor Cyan
Write-Host "  Homepage:        $url" -ForegroundColor White
Write-Host "  About:           http://localhost:3000/about.html" -ForegroundColor White
Write-Host "  Services:        http://localhost:3000/services.html" -ForegroundColor White
Write-Host "  Process:         http://localhost:3000/process.html" -ForegroundColor White
Write-Host "  Contact:         http://localhost:3000/contact.html" -ForegroundColor White
Write-Host ""
Write-Host "  If styles look old: Ctrl+Shift+R to hard-refresh" -ForegroundColor DarkGray
Write-Host "  Press Ctrl+C here to stop the server." -ForegroundColor DarkGray
Write-Host ""
Start-Process $url
npx --yes serve . -l 3000
