@echo off
title STRIKE Platform - Deployment Script

echo.
echo 🚀 STRIKE Platform - Deployment Script
echo ======================================
echo.

REM Check if we're in the right directory
if not exist "index.html" (
    echo ❌ Error: index.html not found. Make sure you're in the project root.
    pause
    exit /b 1
)

echo ✅ Project files found
echo.

REM Check if git is initialized
if not exist ".git" (
    echo 📦 Initializing Git repository...
    git init
    git add .
    git commit -m "Initial commit: STRIKE Platform"
) else (
    echo ✅ Git repository exists
)

REM Add and commit any changes
echo 📝 Adding and committing changes...
git add .

REM Check for changes
git status --porcelain > temp_status.txt
for /f %%i in ("temp_status.txt") do set size=%%~zi
del temp_status.txt

if %size% gtr 0 (
    git commit -m "Update: STRIKE Platform improvements"
    echo ✅ Changes committed
) else (
    echo ℹ️  No changes to commit
)

echo.
echo 🎯 Deployment Options:
echo ======================
echo.
echo 1. GitHub Pages:
echo    - Create a new repository on GitHub
echo    - Run: git remote add origin https://github.com/YOUR_USERNAME/strike-platform.git
echo    - Run: git branch -M main
echo    - Run: git push -u origin main
echo    - Enable GitHub Pages in repository settings
echo.
echo 2. Netlify:
echo    - Visit: https://app.netlify.com
echo    - Drag and drop the project folder
echo    - Or connect your GitHub repository
echo.
echo 3. Vercel:
echo    - Run: npx vercel
echo    - Follow the prompts
echo.
echo 4. Local Testing:
echo    - Run: python -m http.server 8000
echo    - Visit: http://localhost:8000
echo.

echo 🏆 STRIKE Platform is ready for deployment!
echo 📱 Don't forget to update the README.md with your live URL
echo 🌟 Good luck with the hackathon!
echo.
pause