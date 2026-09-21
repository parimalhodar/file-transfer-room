@echo off
setlocal enabledelayedexpansion
title FilePortal - EVENTLET SWITCH
color 0B

echo ==========================================
echo   SWITCHING TO EVENTLET
echo ==========================================
echo.

cd /d "%~dp0"

:: Check if git is available
where git >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Git is not installed or not in PATH
    pause
    exit /b 1
)

:: 1. SET CORRECT REMOTE URL
echo [1/4] Setting remote URL...
git remote set-url origin https://github.com/parimalhodar/file-transfer-room.git 2>nul

:: 2. ADD MODIFIED FILES
echo [2/4] Adding modified files...
git add app.py requirements.txt render.yaml push2.bat

:: 3. COMMIT CHANGES
echo [3/4] Committing...
git commit -m "Switch to Eventlet: Updated config and push script"

:: 4. PUSH TO GITHUB
echo [4/4] Pushing to GitHub...
echo.
echo IMPORTANT: 
echo If prompted, use your GitHub username: parimalhodar
echo For password, use a Personal Access Token (not your GitHub password)
echo.
echo Create a token at: https://github.com/settings/tokens
echo Token needs 'repo' scope selected
echo.

:: Try to push with detailed output
git push -u origin main

:: Check result
if %errorlevel% equ 0 (
    echo.
    echo ==========================================
    echo   PUSH SUCCESSFUL!
    echo ==========================================
    echo.
    echo Next steps on Render:
    echo 1. Go to: https://dashboard.render.com
    echo 2. Select your service: file-transfer-room
    echo 3. Click "Manual Deploy"
    echo 4. Select "Clear Build Cache & Deploy"
    echo ==========================================
) else (
    echo.
    echo ==========================================
    echo   PUSH FAILED
    echo ==========================================
    echo.
    echo Troubleshooting:
    echo 1. Make sure you're logged in as parimalhodar
    echo 2. Use a Personal Access Token instead of password
    echo 3. Check if repository exists: parimalhodar/file-transfer-room
    echo 4. Run: git remote -v (to verify remote URL)
    echo 5. Try: git pull origin main --rebase first
    echo ==========================================
)

echo.
pause