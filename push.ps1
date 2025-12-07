# PowerShell script to push to GitHub
# Make sure the repository exists on GitHub first!

Write-Host "Checking git status..." -ForegroundColor Cyan
git status

Write-Host "`nAttempting to push to GitHub..." -ForegroundColor Cyan
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✓ Successfully pushed to GitHub!" -ForegroundColor Green
    Write-Host "Repository: https://github.com/Amrutha23max/LL-SIMULATION" -ForegroundColor Green
} else {
    Write-Host "`n✗ Push failed. Possible reasons:" -ForegroundColor Red
    Write-Host "  1. Repository doesn't exist on GitHub" -ForegroundColor Yellow
    Write-Host "  2. Authentication issue" -ForegroundColor Yellow
    Write-Host "`nTo create the repository:" -ForegroundColor Cyan
    Write-Host "  1. Go to: https://github.com/new" -ForegroundColor White
    Write-Host "  2. Name: LL-SIMULATION" -ForegroundColor White
    Write-Host "  3. Don't initialize with README" -ForegroundColor White
    Write-Host "  4. Click Create, then run this script again" -ForegroundColor White
}


