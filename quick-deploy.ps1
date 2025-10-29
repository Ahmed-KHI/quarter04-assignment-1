# Quick Deploy Script for GitHub
$username = "Ahmed-KHI"
$repoName = "quarter04-assignment-1"
$remoteUrl = "https://github.com/$username/$repoName.git"

Write-Host "Deploying to: $remoteUrl" -ForegroundColor Green

# Update index.html
if (Test-Path "index.html") {
    (Get-Content "index.html" -Raw) -replace 'YOUR-USERNAME', $username -replace 'YOUR-REPO-NAME', $repoName | Set-Content "index.html" -NoNewline
    Write-Host "Updated index.html" -ForegroundColor Green
}

# Git setup
if (-not (Test-Path ".git")) { git init }
git add .
git commit -m "Initial commit: AI History Presentation"
git branch -M main

# Set remote
try { git remote add origin $remoteUrl } catch { git remote set-url origin $remoteUrl }

Write-Host "`nReady! Now run: git push -u origin main" -ForegroundColor Yellow
Write-Host "Then enable Pages at: https://github.com/$username/$repoName/settings/pages" -ForegroundColor Cyan
Write-Host "Your site: https://$username.github.io/$repoName/" -ForegroundColor Green
