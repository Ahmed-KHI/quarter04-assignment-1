# ========================================
# GitHub Pages Deployment Script
# Governor House IT Initiative - Quarter 4
# ========================================

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  AI History Presentation Deployment   " -ForegroundColor Cyan
Write-Host "  Governor House IT Initiative - Q4    " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Check Prerequisites
Write-Host "[1/6] Checking prerequisites..." -ForegroundColor Yellow

# Check if Git is installed
try {
    $gitVersion = git --version
    Write-Host "  ✓ Git is installed: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "  ✗ Git is not installed!" -ForegroundColor Red
    Write-Host "  Please install Git from: https://git-scm.com/download/win" -ForegroundColor Red
    exit 1
}

# Check if Pandoc is installed (optional but recommended)
try {
    $pandocVersion = pandoc --version | Select-Object -First 1
    Write-Host "  ✓ Pandoc is installed: $pandocVersion" -ForegroundColor Green
    $hasPandoc = $true
} catch {
    Write-Host "  ⚠ Pandoc is not installed (optional)" -ForegroundColor Yellow
    Write-Host "  Install from: https://pandoc.org/installing.html" -ForegroundColor Yellow
    $hasPandoc = $false
}

Write-Host ""

# Step 2: Convert Markdown to HTML (if Pandoc available)
if ($hasPandoc) {
    Write-Host "[2/6] Converting Markdown files to HTML..." -ForegroundColor Yellow
    
    $markdownFiles = @(
        "PRESENTATION-SLIDES.md",
        "ai-history-timeline.md",
        "how-llms-work.md",
        "breakthrough-technologies.md",
        "agentic-ai-section.md",
        "README.md"
    )
    
    foreach ($file in $markdownFiles) {
        if (Test-Path $file) {
            $htmlFile = $file -replace '\.md$', '.html'
            $title = $file -replace '\.md$', '' -replace '-', ' '
            
            Write-Host "  Converting $file..." -ForegroundColor Gray
            pandoc $file -o $htmlFile -s --css=style.css --metadata title="$title" 2>$null
            
            if (Test-Path $htmlFile) {
                Write-Host "  ✓ Created $htmlFile" -ForegroundColor Green
            }
        }
    }
    Write-Host "  ✓ Conversion complete!" -ForegroundColor Green
} else {
    Write-Host "[2/6] Skipping Markdown conversion (Pandoc not available)" -ForegroundColor Yellow
}

Write-Host ""

# Step 3: Initialize Git Repository
Write-Host "[3/6] Initializing Git repository..." -ForegroundColor Yellow

if (-not (Test-Path ".git")) {
    git init | Out-Null
    Write-Host "  ✓ Git repository initialized" -ForegroundColor Green
} else {
    Write-Host "  ✓ Git repository already exists" -ForegroundColor Green
}

Write-Host ""

# Step 4: Get GitHub Repository URL
Write-Host "[4/6] GitHub Repository Setup" -ForegroundColor Yellow
Write-Host ""
Write-Host "Please provide your GitHub repository details:" -ForegroundColor Cyan
Write-Host ""

$username = Read-Host "Enter your GitHub username"
$repoName = Read-Host "Enter repository name (default: quarter-4-ai-history)"

if ([string]::IsNullOrWhiteSpace($repoName)) {
    $repoName = "quarter-4-ai-history"
}

$remoteUrl = "https://github.com/$username/$repoName.git"

Write-Host ""
Write-Host "Repository URL: $remoteUrl" -ForegroundColor Cyan
Write-Host ""

# Step 5: Update index.html with correct GitHub link
Write-Host "[5/6] Updating GitHub link in index.html..." -ForegroundColor Yellow

if (Test-Path "index.html") {
    $indexContent = Get-Content "index.html" -Raw
    $indexContent = $indexContent -replace 'YOUR-USERNAME', $username
    $indexContent = $indexContent -replace 'quarter-4-ai-history', $repoName
    $indexContent | Set-Content "index.html" -NoNewline
    Write-Host "  ✓ Updated index.html with your GitHub username" -ForegroundColor Green
} else {
    Write-Host "  ⚠ index.html not found" -ForegroundColor Yellow
}

Write-Host ""

# Step 6: Git Operations
Write-Host "[6/6] Preparing to push to GitHub..." -ForegroundColor Yellow

# Add all files
Write-Host "  Adding files to Git..." -ForegroundColor Gray
git add .

# Commit
Write-Host "  Creating commit..." -ForegroundColor Gray
git commit -m "Initial commit: AI History Presentation for Governor House Quarter 4" | Out-Null

# Check if remote exists
$remoteExists = git remote | Select-String "origin"

if ($remoteExists) {
    Write-Host "  Updating remote URL..." -ForegroundColor Gray
    git remote set-url origin $remoteUrl
} else {
    Write-Host "  Adding remote origin..." -ForegroundColor Gray
    git remote add origin $remoteUrl
}

# Rename branch to main
Write-Host "  Setting branch to main..." -ForegroundColor Gray
git branch -M main

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  Setup Complete! ✓                    " -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# Final Instructions
Write-Host "NEXT STEPS:" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Create repository on GitHub:" -ForegroundColor Yellow
Write-Host "   • Go to https://github.com/new" -ForegroundColor White
Write-Host "   • Repository name: $repoName" -ForegroundColor White
Write-Host "   • Make it PUBLIC (required for free GitHub Pages)" -ForegroundColor White
Write-Host "   • DO NOT initialize with README" -ForegroundColor White
Write-Host ""

Write-Host "2. Push your code:" -ForegroundColor Yellow
Write-Host "   Run this command:" -ForegroundColor White
Write-Host "   git push -u origin main" -ForegroundColor Cyan
Write-Host ""

Write-Host "3. Enable GitHub Pages:" -ForegroundColor Yellow
Write-Host "   • Go to: https://github.com/$username/$repoName/settings/pages" -ForegroundColor White
Write-Host "   • Source: Branch 'main', folder '/ (root)'" -ForegroundColor White
Write-Host "   • Click 'Save'" -ForegroundColor White
Write-Host ""

Write-Host "4. Your website will be live at:" -ForegroundColor Yellow
Write-Host "   https://$username.github.io/$repoName/" -ForegroundColor Green -BackgroundColor Black
Write-Host ""

Write-Host "5. Submit your assignment:" -ForegroundColor Yellow
Write-Host "   https://forms.gle/aJiPAykB8YGdsd7R8" -ForegroundColor White
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Ask if user wants to push now
$pushNow = Read-Host "Would you like to push to GitHub now? (y/n)"

if ($pushNow -eq 'y' -or $pushNow -eq 'Y' -or $pushNow -eq 'yes') {
    Write-Host ""
    Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
    Write-Host ""
    
    try {
        git push -u origin main
        Write-Host ""
        Write-Host "✓ Successfully pushed to GitHub!" -ForegroundColor Green
        Write-Host ""
        Write-Host "Now enable GitHub Pages in repository settings." -ForegroundColor Cyan
        Write-Host "Your site will be live in 1-2 minutes at:" -ForegroundColor Cyan
        Write-Host "https://$username.github.io/$repoName/" -ForegroundColor Green -BackgroundColor Black
    } catch {
        Write-Host ""
        Write-Host "✗ Push failed. Make sure you:" -ForegroundColor Red
        Write-Host "  1. Created the repository on GitHub" -ForegroundColor Yellow
        Write-Host "  2. Have proper authentication (use GitHub Desktop or Personal Access Token)" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Try running manually:" -ForegroundColor Cyan
        Write-Host "git push -u origin main" -ForegroundColor White
    }
} else {
    Write-Host ""
    Write-Host "OK! When ready, run:" -ForegroundColor Yellow
    Write-Host "git push -u origin main" -ForegroundColor Cyan
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Good luck with your presentation! 🚀  " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""